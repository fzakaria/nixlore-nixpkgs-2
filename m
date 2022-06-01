From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.25.0 -> 0.25.1
Date: Wed, 01 Jun 2022 03:23:11 +0000
Message-ID: <175243.c1143075679@nixpkgs.nixlore.dev>
In-Reply-To: <175243@nixpkgs.nixlore.dev>
References: <175243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175243#issuecomment-1143075679
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's working for me,
> 
> ```nix
>   home.packages = with pkgs; [
>     (let src = fetchgit {
>       url = "https://github.com/leungbk/nixpkgs";
>       sparseCheckout = ''
>         pkgs/applications/terminal-emulators/kitty
>       '';
>       rev = "f3c611217c8973317b671c95274bcb5e86de0527";
>       sha256 = "sha256-6a3FntHp8VNTe4ZJEZoOM0chHd40jUA7gjEafZimD1s=";
>     };
>     in callPackage "${src}/pkgs/applications/terminal-emulators/kitty" {
>       inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics Foundation IOKit Kernel OpenGL;
>     })
>   ];
> ```
> 
> I'm using the aarch64-linux VM on mac m1
> 
> Not sure why did I have to add `darwin.apple_sdk` though.

@sandangel see https://nixos.org/guides/nix-pills/callpackage-design-pattern.html. You're calling the `kitty/default.nix` with arguments set by default to their corresponding values in `all-packages.nix`. Your darwin overrides are needed because although `kitty/default.nix` takes `Cocoa`, `CoreGraphics`, etc. arguments, those arguments are not defined at the top level `all-packages.nix`; however, there is a `darwin` value in that package set that has the right shape (`apple_sdk` attr, inside of which lies a `frameworks` attr, etc...)

The reason you don't ordinarily need to think about this in your config files is that you're typically installing `pkgs.kitty` as it is defined in `all-packages.nix`, where the overrides are already specified, whereas in your example you're  defining your own derivation.
