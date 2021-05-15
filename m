From: "robwhitaker" <robwhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] godot: 3.2.2 -> 3.3.2
Date: Sat, 15 May 2021 17:45:16 +0000
Message-ID: <123126.rc632987081@nixpkgs.nixlore.dev>
In-Reply-To: <123126.rc632984525@nixpkgs.nixlore.dev>
References: <123126@nixpkgs.nixlore.dev> <123126.rc632984525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123126#discussion_r632987081
X-GitHub-Login: robwhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -7,16 +7,17 @@ let
>    options = {
>      touch = libXi != null;
>      pulseaudio = false;
> +    udev = false;

That's the more ideal way to do it, but it doesn't quite work. Even with the `libudev` library included in `buildInputs`, the build process throws:
```
platform/x11/libudev-so_wrap.c:96:10: fatal error: libudev.h: No such file or directory
   96 | #include <libudev.h>
```
So just including `libudev` doesn't allow us to actually enable it for the build. I'd imagine the fix for this is an extra line of wiring somewhere, but I don't really know where. Maybe patching in another `env.ParseConfig` (something like `env.ParseConfig("pkg-config libudev --cflags --libs")`) would do it, but that's mostly an uninformed hunch.
