From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: Fix build for aarch64-darwin
Date: Wed, 20 Jul 2022 17:24:49 +0000
Message-ID: <180327.rc925871100@nixpkgs.nixlore.dev>
In-Reply-To: <180327.rc924987970@nixpkgs.nixlore.dev>
References: <180327@nixpkgs.nixlore.dev> <180327.rc924987970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180327#discussion_r925871100
X-GitHub-Login: vcunat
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

Please don't.  Probably commit it into nixpkgs repo.  The download will probably keep changing the hash over time, due to the way it's generated dynamically by GitHub.
