From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elpa-packages: build xeft dynamic module
Date: Sun, 20 Aug 2023 04:21:22 +0000
Message-ID: <249753.rc1299297304@nixpkgs.nixlore.dev>
In-Reply-To: <249753.patch.f2a6d6891ed3@nixpkgs.nixlore.dev>
References: <249753@nixpkgs.nixlore.dev> <249753.patch.f2a6d6891ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249753#discussion_r1299297304
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
> @@ -63,6 +63,22 @@ self: let
> [...]
>        });
> +
> +      xeft = super.xeft.overrideAttrs (old: let
> +        libExt = pkgs.stdenv.targetPlatform.extensions.sharedLibrary;
> +      in {
> +        dontUnpack = false;
> +
> +        buildInputs = (old.buildInputs or [ ]) ++ [pkgs.xapian];

```suggestion
        buildInputs = (old.buildInputs or [ ]) ++ [ pkgs.xapian ];
```
