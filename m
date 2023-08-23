From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elpa-packages: build xeft dynamic module
Date: Wed, 23 Aug 2023 13:35:19 +0000
Message-ID: <249753.rc1303033049@nixpkgs.nixlore.dev>
In-Reply-To: <249753.rc1299397660@nixpkgs.nixlore.dev>
References: <249753@nixpkgs.nixlore.dev> <249753.rc1299397660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249753#discussion_r1303033049
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
> @@ -158,6 +158,23 @@ self: let
> [...]
>        );
>  
> +      xeft = super.xeft.overrideAttrs (old: let
> +        libExt = pkgs.stdenv.targetPlatform.extensions.sharedLibrary;
> +      in {
> +        dontUnpack = false;
> +
> +        buildInputs = (old.buildInputs or [ ]) ++ [pkgs.xapian];

Done.
