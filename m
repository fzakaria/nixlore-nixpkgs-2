From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gzdoom (4.7.1) doesn't run due to kdialog error
Date: Tue, 08 Feb 2022 16:49:24 +0000
Message-ID: <154918.c1032834913@nixpkgs.nixlore.dev>
In-Reply-To: <154918@nixpkgs.nixlore.dev>
References: <154918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154918#issuecomment-1032834913
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know nothing about gzdoom and new to NixOS. But I've tried to fix this by doing something like this:
```
diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
index e38294ff401..670a99dd40a 100644
--- a/pkgs/games/gzdoom/default.nix
+++ b/pkgs/games/gzdoom/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, makeWrapper, openal, fluidsynth
+{ lib, stdenv, fetchFromGitHub, substituteAll, kdialog, cmake, makeWrapper, openal, fluidsynth
, soundfont-fluid, libGL, SDL2, bzip2, zlib, libjpeg, libsndfile, mpg123
, game-music-emu, pkg-config, copyDesktopItems, makeDesktopItem }:

@@ -83,6 +83,10 @@ let
runHook postInstall
'';

+    fixupPhase = ''
+      wrapProgram $out/lib/gzdoom/gzdoom --prefix PATH ":" ${lib.makeBinPath [ kdialog ]}
+    '';
+
meta = with lib; {
homepage = "https://github.com/coelckers/gzdoom";
description =
```
The problem seems solved.
```
$ gzdoom
GZDoom <unknown version> -  - SDL version
Compiled on Jan  1 1980

OS: NixOS 22.05 (Quokka), Linux 5.15.19-xanmod1-tt on x86_64
M_LoadDefaults: Load system defaults.
```
But soon it pops up saying that

> Cannot find a game IWAD (doom.wad, doom2.wad, heretic.wad, etc.).
>Did you install GZDoom properly? You can do either of the following:
>
>1. Place one or more of these wads in ~/.config/gzdoom/.
>2. Edit your ~/.config/gzdoom/gzdoom.ini and add the directories of your
iwads to the list beneath [IWADSearch.Directories]

Any idea about this?
