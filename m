From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sun, 16 Apr 2023 21:35:02 +0000
Message-ID: <226218.rc1168033576@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1167436947@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1167436947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1168033576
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

> * `withXorg = false` should remove Xft from dependencies

I was thinking about this too, but for full user control, I don't want the expression to involve itself too much in logic that IMO should be upstream's responsibility. I think that if there are conflicting `./configure` flags, upstream should make it fail with an appropriate error message. This is also the same policy I practiced in GNURadio's expression, where there the logic of the different components' internal dependencies are much better documented, but much more complex. And indeed up to [some small mistakes](https://github.com/gnuradio/gnuradio/issues/3252), GNURadio is very responsible for this. With `mlterm` the relation between the different build features it's not well documented at all so I don't want to implement such logic based on Guess.

> `withCairo` should be true by default

`typeEnginesChoices.cairo = true;` by default (at least now).
