From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sun, 16 Apr 2023 14:28:18 +0000
Message-ID: <226218.rc1167954874@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1167436947@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1167436947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1167954874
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

> Xft should automagically disable itself when !withXorg and withCairo should be on by default on any platform it's supported on.

Could you rephrase that please?
