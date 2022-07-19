From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: Fix build for aarch64-darwin
Date: Tue, 19 Jul 2022 21:54:49 +0000
Message-ID: <180327.rc924987970@nixpkgs.nixlore.dev>
In-Reply-To: <180327.patch.940b020fe73f@nixpkgs.nixlore.dev>
References: <180327@nixpkgs.nixlore.dev> <180327.patch.940b020fe73f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180327#discussion_r924987970
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -43,6 +43,12 @@ let
>        # Patch framework detection to support X.framework/X.tbd,
>        # extending the current support for X.framework/X.
>        ./qtbase.patch.d/0012-qtbase-tbd-frameworks.patch
> +
> +      (fetchurl {

I have to use `fetchurl` instead of `fetchpatch` due to this issue: https://github.com/NixOS/nixpkgs/issues/182141.
