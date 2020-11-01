From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unciv: init at 3.12.8
Date: Sun, 01 Nov 2020 19:43:00 +0000
Message-ID: <91123.c720140896@nixpkgs.nixlore.dev>
In-Reply-To: <91123@nixpkgs.nixlore.dev>
References: <91123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91123#issuecomment-720140896
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, interesting. When I try to install it globally in my /etc/nixos/configuration.nix in which I have source to my local nixpkgs checkout then I get this error:

```
Packing textures - 110ms
WARNING: An illegal reflective access operation has occurred
WARNING: Illegal reflective access by org.lwjgl.LWJGLUtil$3 (file:/nix/store/y6ppqr188p5yfi1lbk31lscpg7jink9h-Unciv.jar) to method java.lang.ClassLoader.findLibrary(java.lang.String)
WARNING: Please consider reporting this to the maintainers of org.lwjgl.LWJGLUtil$3
WARNING: Use --illegal-access=warn to enable warnings of further illegal reflective access operations
WARNING: All illegal access operations will be denied in a future release
libGL error: MESA-LOADER: failed to open i965 (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: i965
libGL error: MESA-LOADER: failed to open i965 (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: i965
libGL error: MESA-LOADER: failed to open swrast (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: swrast
Exception in thread "LWJGL Application" com.badlogic.gdx.utils.GdxRuntimeException: OpenGL is not supported by the video driver.
	at com.badlogic.gdx.backends.lwjgl.LwjglGraphics.createDisplayPixelFormat(LwjglGraphics.java:356)
	at com.badlogic.gdx.backends.lwjgl.LwjglGraphics.setupDisplay(LwjglGraphics.java:250)
	at com.badlogic.gdx.backends.lwjgl.LwjglApplication.mainLoop(LwjglApplication.java:146)
	at com.badlogic.gdx.backends.lwjgl.LwjglApplication$1.run(LwjglApplication.java:128)
Caused by: org.lwjgl.LWJGLException: X Error - disp: 0x7f6100022d80 serial: 221 error: BadValue (integer parameter out of range for operation) request_code: 152 minor_code: 24
	at org.lwjgl.opengl.LinuxDisplay.globalErrorHandler(LinuxDisplay.java:320)
	at org.lwjgl.opengl.LinuxDisplay.nDefineCursor(Native Method)
	at org.lwjgl.opengl.LinuxDisplay.updateCursor(LinuxDisplay.java:439)
	at org.lwjgl.opengl.LinuxDisplay.updatePointerGrab(LinuxDisplay.java:429)
	at org.lwjgl.opengl.LinuxDisplay.updateInputGrab(LinuxDisplay.java:574)
	at org.lwjgl.opengl.LinuxDisplay.destroyMouse(LinuxDisplay.java:991)
	at org.lwjgl.input.Mouse.destroy(Mouse.java:320)
	at org.lwjgl.opengl.Display.destroyWindow(Display.java:346)
	at org.lwjgl.opengl.Display.create(Display.java:859)
	at org.lwjgl.opengl.Display.create(Display.java:757)
	at com.badlogic.gdx.backends.lwjgl.LwjglGraphics.createDisplayPixelFormat(LwjglGraphics.java:348)
	... 3 more
milan@nixos> cat `which unciv`                                                                                                        ~
#! /nix/store/j206pskg2yzyla1cnfrb9kb5n5bfvjgm-bash-4.4-p23/bin/bash -e
export LD_LIBRARY_PATH='/nix/store/d5q09gyjg31mz6adg0px4r3xw183j42j-libpulseaudio-13.0/lib:/nix/store/97ka6sxxgickcwswh8vj8s027hzivzdq-libXxf86vm-1.1.4/lib'${LD_LIBRARY_PATH:+':'}$LD_LIBRARY_PATH
export PATH='/nix/store/4nk0r7vpcbfsc7hrpipxzl3ga08g007z-openjdk-14.0.2-ga/bin'${PATH:+':'}$PATH
exec "/nix/store/4nk0r7vpcbfsc7hrpipxzl3ga08g007z-openjdk-14.0.2-ga/bin/java"  -jar /nix/store/y6ppqr188p5yfi1lbk31lscpg7jink9h-Unciv.jar "$@"
```

But when I install it with `nix-shell -p unciv` from my overlay (which is exactly same as my local checkout of nixpkgs) then I get it running OK:

```
milan@nixos> nix-shell -p unciv                                                                                                       ~

[nix-shell:~]$ unciv
Packing textures - 91ms
Loading ruleset - 263ms
Loading ruleset - 107ms
Mod loaded successfully: Civilization 6 Mod

Loading percent complete of languages - 2ms
Natural Wonders for this game: [Barringer Crater]
    Thread Thread-8 still running in UncivGame.dispose().

[nix-shell:~]$ cat `which unciv`
#! /nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/bash -e
export LD_LIBRARY_PATH='/nix/store/aammk7lmfhdwdbiw3mpfcb0g5l73i24g-libpulseaudio-13.0/lib:/nix/store/h103jxfhpqzxvlwbs8qb0lwfi3ifdsm1-libXxf86vm-1.1.4/lib'${LD_LIBRARY_PATH:+':'}$LD_LIBRARY_PATH
export PATH='/nix/store/3gpmm2lpl85g0ivlqpcrdp0k08xa25x8-openjdk-14.0.2-ga/bin'${PATH:+':'}$PATH
exec "/nix/store/3gpmm2lpl85g0ivlqpcrdp0k08xa25x8-openjdk-14.0.2-ga/bin/java"  -jar /nix/store/y6ppqr188p5yfi1lbk31lscpg7jink9h-Unciv.jar "$@"
```

Any idea what problem is it? I have for example steam enabed and installed in my global configuration.nix and it works.
