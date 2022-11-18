From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Fri, 18 Nov 2022 06:16:09 +0000
Message-ID: <201734.rc1026062405@nixpkgs.nixlore.dev>
In-Reply-To: <201734.patch.65e307825c22@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev> <201734.patch.65e307825c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#discussion_r1026062405
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -38,12 +38,29 @@ rec {
> [...]
> +      //
> +      lib.optionalAttrs (drv ? __spliced) {
> +        __spliced = {} // (lib.mapAttrs (_: sDrv: overrideDerivation sDrv f) drv.__spliced);
> +      });
> +
> +  overrideAttrs = drv: f:
> +    let
> +      newDrv = drv.overrideAttrs f;

it's not using ` newDrv = derivation (drv.drvAttrs // (f drv));` so maybe the warning in https://nixos.org/manual/nixpkgs/stable/#sec-pkg-overrideDerivation doesn't apply?


>Warning

>Do not use this function in Nixpkgs as it evaluates a Derivation before modifying it, which breaks package abstraction and removes error-checking of function arguments. In addition, this evaluation-per-function application incurs a performance penalty, which can become a problem if many overrides are used. It is only intended for ad-hoc customisation, such as in ~/.config/nixpkgs/config.nix.
