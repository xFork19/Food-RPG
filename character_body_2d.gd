extends CharacterBody2D

var falltime=0.0
var musictoggle = true
var falling =false
var insanityTimer = 0
var SPEED=150;
const JUMP_VELOCITY = -350.0

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var insanityBar: ProgressBar = $CanvasLayer/InsanityBar

@onready var firstBG: TextureRect = $CanvasLayer2/"1st"
@onready var secondBG: TextureRect = $CanvasLayer2/"2nd"

@onready var Banana: TextureRect = $CanvasLayer3/Bannana
@onready var Broccoli: TextureRect = $CanvasLayer3/Broccoli
@onready var Burger: TextureRect = $CanvasLayer3/Burger
@onready var Carrot: TextureRect = $CanvasLayer3/Carrot
@onready var Chips: TextureRect = $CanvasLayer3/Chips
@onready var Eggplant: TextureRect = $CanvasLayer3/Eggplant
@onready var Fries: TextureRect = $CanvasLayer3/Fries
@onready var Grapes: TextureRect = $CanvasLayer3/Grapes
@onready var Lemon: TextureRect = $CanvasLayer3/Lemon
@onready var Potato: TextureRect = $CanvasLayer3/Potato
@onready var Straw: TextureRect = $CanvasLayer3/Straw
@onready var Sushi: TextureRect = $CanvasLayer3/Sushi
@onready var Apple: TextureRect = $CanvasLayer3/Apple
func _ready() -> void:
	Apple.visible=false
	Banana.visible=false
	Broccoli.visible=false
	Burger.visible=false
	Carrot.visible=false
	Chips.visible=false
	Eggplant.visible=false
	Fries.visible=false
	Grapes.visible=false
	Lemon.visible=false
	Potato.visible=false
	Straw.visible=false
	Sushi.visible=false

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("interact"):
		if position.x+10>-1447 and position.x-10<-1447 and position.y+10>-3119 and position.y-10<-3119:
			Banana.visible=true
			print("banana")
		elif position.x+10>-1370 and position.x-10<-1370 and position.y+10>-3135 and position.y-10<-3135:
			print("broccoli")
			Broccoli.visible=true
		elif position.x+10>-1054 and position.x-10<-1054 and position.y+10>-3167 and position.y-10<-3167:
			print("burger")
			Burger.visible=true
		elif position.x+10>-867 and position.x-10<-867 and position.y+10>-3207 and position.y-10<-3207:
			print("carrot")
			Carrot.visible=true
		elif position.x+10>-633 and position.x-10<-633 and position.y+10>-3187 and position.y-10<-3187:
			print("chips")
			Chips.visible=true
		elif position.x+10>-519 and position.x-10<-519 and position.y+10>-2659 and position.y-10<-2659:
			print("eggplant")
			Eggplant.visible=true
		elif position.x+10>-793 and position.x-10<-793 and position.y+10>-2739 and position.y-10<-2739:
			print("fries")
			Fries.visible=true
		elif position.x+10>-1041 and position.x-10<-1041 and position.y+10>-2739 and position.y-10<-2739:
			print("grapes")
			Grapes.visible=true
		elif position.x+10>-1313 and position.x-10<-1313 and position.y+10>-2767 and position.y-10<-2767:
			Apple.visible=true
			print("apple")
		elif position.x+10>-1283 and position.x-10<-1283 and position.y+10>-2447 and position.y-10<-2447:
			print("lemon")
			Lemon.visible=true
		elif position.x+10>-1298 and position.x-10<-1298 and position.y+10>-2003 and position.y-10<-2003:
			print("potato")
			Potato.visible=true
		elif position.x+10>-620 and position.x-10<-620 and position.y+10>-1787 and position.y-10<-1787:
			print("strawberry")
			Straw.visible=true
		elif position.x+10>-991 and position.x-10<-991 and position.y+10>-1523 and position.y-10<-1523:
			print("sushi")
			Sushi.visible=true
	if Apple.visible==true:
		if Input.is_action_pressed("1") or Input.is_action_pressed("2") or Input.is_action_pressed("4"):
			Apple.visible=false
			position.x=-518
			position.y=-2900
		elif Input.is_action_pressed("3"):
			Apple.visible=false
	if Banana.visible==true:
		if Input.is_action_pressed("1") or Input.is_action_pressed("2") or Input.is_action_pressed("3"):
			Banana.visible=false
			position.x=-1603.0
			position.y=-3140.0
		elif Input.is_action_pressed("4"):
			Banana.visible=false
	if Broccoli.visible==true:
		if Input.is_action_pressed("1") or Input.is_action_pressed("2") or Input.is_action_pressed("3"):
			Broccoli.visible=false
			position.x=-1603.0
			position.y=-3140.0
		elif Input.is_action_pressed("4"):
			Broccoli.visible=false
	if Burger.visible==true:
		if Input.is_action_pressed("2") or Input.is_action_pressed("3") or Input.is_action_pressed("4"):
			Burger.visible=false
			position.x=-1603.0
			position.y=-3140.0
		elif Input.is_action_pressed("1"):
			Burger.visible=false
	if Carrot.visible==true:
		if Input.is_action_pressed("2") or Input.is_action_pressed("3") or Input.is_action_pressed("4"):
			Carrot.visible=false
			position.x=-1603.0
			position.y=-3140.0
		elif Input.is_action_pressed("1"):
			Carrot.visible=false
	if Chips.visible==true:
		if Input.is_action_pressed("1") or Input.is_action_pressed("3") or Input.is_action_pressed("4"):
			Chips.visible=false
			position.x=-1603.0
			position.y=-3140.0
		elif Input.is_action_pressed("2"):
			Chips.visible=false
	if Eggplant.visible==true:
		if Input.is_action_pressed("1") or Input.is_action_pressed("2") or Input.is_action_pressed("4"):
			Eggplant.visible=false
			position.x=-518
			position.y=-2900
		elif Input.is_action_pressed("3"):
			Eggplant.visible=false
	if Fries.visible==true:
		if Input.is_action_pressed("1") or Input.is_action_pressed("3") or Input.is_action_pressed("4"):
			Fries.visible=false
			position.x=-518
			position.y=-2900
		elif Input.is_action_pressed("2"):
			Fries.visible=false
	if Grapes.visible==true:
		if Input.is_action_pressed("2") or Input.is_action_pressed("3") or Input.is_action_pressed("4"):
			Grapes.visible=false
			position.x=-518
			position.y=-2900
		elif Input.is_action_pressed("1"):
			Grapes.visible=false
	if Lemon.visible==true:
		if Input.is_action_pressed("1") or Input.is_action_pressed("3") or Input.is_action_pressed("4"):
			Lemon.visible=false
			position.x=-518
			position.y=-2900
		elif Input.is_action_pressed("2"):
			Lemon.visible=false
	if Potato.visible==true:
		if Input.is_action_pressed("1") or Input.is_action_pressed("3") or Input.is_action_pressed("4"):
			Potato.visible=false
			position.x=-1186
			position.y=-2003
		elif Input.is_action_pressed("2"):
			Potato.visible=false
	if Straw.visible==true:
		if Input.is_action_pressed("1") or Input.is_action_pressed("2") or Input.is_action_pressed("3"):
			Straw.visible=false
			position.x=-1186
			position.y=-2003
		elif Input.is_action_pressed("4"):
			Straw.visible=false
	if Sushi.visible==true:
		if Input.is_action_pressed("2") or Input.is_action_pressed("3") or Input.is_action_pressed("4"):
			Sushi.visible=false
			position.x=-1186
			position.y=-2003
		elif Input.is_action_pressed("1"):
			Sushi.visible=false
	
	
	if $mainmusic.playing ==false and musictoggle==true:
		$mainmusic.play()
	$walking.playing ==false
	if position.y>-2700:
		firstBG.visible=false
	if position.y>-2300:
		secondBG.visible=false
	if Input.is_action_pressed("restart"):
		#second checkpoint
		if position.y<-3000:
			position.x=-1603.0
			position.y=-3140.0
		elif position.y<-2440:
			position.x=-518
			position.y=-2900
		elif position.y<-1500:
			position.x=-1186
			position.y=-2003
	
	if Input.is_action_pressed("right") or Input.is_action_pressed("left"):
		print(position.x)
		print(position.y)
		animated_sprite_2d.play("right")
		if $walking.playing ==false:
			$walking.play()
		if Input.is_action_pressed("right"):
			animated_sprite_2d.flip_h=false
		elif Input.is_action_pressed("left"):
			animated_sprite_2d.flip_h=true
		if Input.is_action_pressed("sprint"):
			SPEED=250
						
		else:
			SPEED=150
	else:
			animated_sprite_2d.play("idle")	
			
		
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
