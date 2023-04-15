From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sat, 15 Apr 2023 08:19:01 +0000
Message-ID: <226218.rc1167436947@nixpkgs.nixlore.dev>
In-Reply-To: <226218.patch.52016d5cf70b@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.patch.52016d5cf70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1167436947
X-GitHub-Login: Atemu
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

W.r.t. no list args, how I'd like this to look like would be this:

```suggestion
  mlterm-wayland = mlterm.override {
    withWayland = true;
    withXorg = false;
```

Xft should automagically disable itself when !withXorg and withCairo should be on by default on any platform it's supported on.
