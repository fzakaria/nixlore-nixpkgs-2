From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.quazip: init
Date: Wed, 01 Jun 2022 13:21:09 +0000
Message-ID: <175084.rc886799182@nixpkgs.nixlore.dev>
In-Reply-To: <175084.rc885073484@nixpkgs.nixlore.dev>
References: <175084@nixpkgs.nixlore.dev> <175084.rc885073484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175084#discussion_r886799182
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quazip/default.nix b/pkgs/development/libraries/quazip/default.nix
> @@ -1,4 +1,4 @@
> -{ fetchFromGitHub, lib, stdenv, zlib, qtbase, cmake, fixDarwinDylibNames }:
> +{ fetchFromGitHub, lib, stdenv, zlib, qtbase, qt5compat ? null , cmake, fixDarwinDylibNames }:

`qt5compat` contains unsupported Qt5 API's for Qt6 and only available in `qt6Packages` scope. Since we are calling this derivation from both `qt6Packages` and `libsForQt5` scope, we need to keep this.
