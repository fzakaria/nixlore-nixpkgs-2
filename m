From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Mon, 17 Apr 2023 15:58:49 +0000
Message-ID: <226218.rc1168954867@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1167436947@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1167436947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1168954867
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2566,8 +2566,11 @@ with pkgs;
> [...]
>  
> -  mlterm = darwin.apple_sdk_11_0.callPackage ../applications/terminal-emulators/mlterm {
> -    inherit (darwin.apple_sdk_11_0.frameworks) Cocoa;
> +  mlterm = callPackage ../applications/terminal-emulators/mlterm { };
> +  mlterm-wayland = mlterm.override {
> +    guiChoices = ["wayland"];
> +    typeEnginesChoices = ["cairo"];
> +    enableX = false;

> For a feature a user might want to wholly disable in all its forms (as in the case of X11), adding such a "master switch" makes sense. User turns off "X11 support" -> package turns off all X11-related features and removes xorg packages from inputs.

Using your `<xlib-feature> ? withX11` suggestion is indeed a good idea. Marking conversation as resolved.
