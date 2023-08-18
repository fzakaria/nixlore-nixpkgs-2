From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elpa-packages: build xeft dynamic module
Date: Fri, 18 Aug 2023 21:57:42 +0000
Message-ID: <249753.rc1298890771@nixpkgs.nixlore.dev>
In-Reply-To: <249753.patch.5fe3bf0befb6@nixpkgs.nixlore.dev>
References: <249753@nixpkgs.nixlore.dev> <249753.patch.5fe3bf0befb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249753#discussion_r1298890771
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
> @@ -158,6 +158,23 @@ self: let
> [...]
>  
> +      xeft = super.xeft.overrideAttrs (old: let
> +        libExt = pkgs.stdenv.targetPlatform.extensions.sharedLibrary;
> +      in {
> +        dontUnpack = false;
> +
> +        buildInputs = (old.buildInputs or [ ]) ++ [pkgs.xapian];
> +        buildPhase = ''

nitpick

```suggestion
        buildPhase = (old.buildPhase or "") + ''
```
