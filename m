From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Fri, 18 Nov 2022 06:16:49 +0000
Message-ID: <201734.rc1026062692@nixpkgs.nixlore.dev>
In-Reply-To: <201734.patch.65e307825c22@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev> <201734.patch.65e307825c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#discussion_r1026062692
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -38,12 +38,29 @@ rec {
> [...]
> +        nativeDrv = overrideDerivation drv.nativeDrv f;
> +      })
> +      //
> +      lib.optionalAttrs (drv ? __spliced) {
> +        __spliced = {} // (lib.mapAttrs (_: sDrv: overrideDerivation sDrv f) drv.__spliced);
> +      });
> +
> +  overrideAttrs = drv: f:

TODO: add docs
