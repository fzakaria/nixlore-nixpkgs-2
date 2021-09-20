From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/games: switch to fetchFromGitHub
Date: Mon, 20 Sep 2021 15:48:27 +0000
Message-ID: <138531.rc712296096@nixpkgs.nixlore.dev>
In-Reply-To: <138531.rc712240712@nixpkgs.nixlore.dev>
References: <138531@nixpkgs.nixlore.dev> <138531.rc712240712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138531#discussion_r712296096
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/uqm/3dovideo.nix b/pkgs/games/uqm/3dovideo.nix
> @@ -13,13 +13,15 @@ let
>      slides.intro = 3DOVID:addons/3dovideo/intro/intro.duk
>    '' + lib.concatMapStrings makeSpin (lib.range 0 24));
>  
> -  helper = with haskellPackages; mkDerivation {
> +  helper = with haskellPackages; mkDerivation rec {
>      pname = "uqm3donix";

> @aszlig how to test if uqm3donix builds without having the CD?

Unfortunately, the 3DO content is non-free, so I think there is no way to test it easily.

Just tested this branch with the following diff applied and it works:

```diff
diff --git a/pkgs/games/uqm/default.nix b/pkgs/games/uqm/default.nix
index a06c1b3b665..5b67b9bce94 100644
--- a/pkgs/games/uqm/default.nix
+++ b/pkgs/games/uqm/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, pkg-config, libGLU, libGL
+{ stdenv, lib, fetchurl, fetchFromGitHub, pkg-config, libGLU, libGL
 , SDL, SDL_image, libpng, libvorbis, libogg, libmikmod
 
 , use3DOVideos ? false, requireFile ? null, writeText ? null
@@ -12,7 +12,7 @@ assert use3DOVideos -> requireFile != null && writeText != null
 
 let
   videos = import ./3dovideo.nix {
-    inherit stdenv lib requireFile writeText fetchurl haskellPackages;
+    inherit stdenv lib requireFile writeText fetchFromGitHub haskellPackages;
   };
 
   remixPacks = lib.imap1 (num: sha256: fetchurl rec {

```
