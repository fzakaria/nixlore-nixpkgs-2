From: =?utf-8?q?Jakub_K=C4=85dzio=C5=82ka?= <kuba@kadziolka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty: fix build
Date: Fri, 26 Feb 2021 21:01:26 +0000
Message-ID: <114508.patch.5e401dcd2bdb@nixpkgs.nixlore.dev>
In-Reply-To: <114508@nixpkgs.nixlore.dev>
References: <114508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114508/commits/5e401dcd2bdb769438ef4902faeea231beeaf67a
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use postInstall instead of installPhase to give the cargo hooks a chance
to set $releaseDir.
---
 .../terminal-emulators/alacritty/default.nix             | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/alacritty/default.nix b/pkgs/applications/terminal-emulators/alacritty/default.nix
index b14b874d60cf..a7dcd0959d33 100644
--- a/pkgs/applications/terminal-emulators/alacritty/default.nix
+++ b/pkgs/applications/terminal-emulators/alacritty/default.nix
@@ -90,12 +90,7 @@ rustPlatform.buildRustPackage rec {
       --replace xdg-open ${xdg-utils}/bin/xdg-open
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D $releaseDir/alacritty $out/bin/alacritty
-
-  '' + (
+  postInstall = (
     if stdenv.isDarwin then ''
       mkdir $out/Applications
       cp -r extra/osx/Alacritty.app $out/Applications
@@ -126,8 +121,6 @@ rustPlatform.buildRustPackage rec {
     tic -xe alacritty,alacritty-direct -o "$terminfo/share/terminfo" extra/alacritty.info
     mkdir -p $out/nix-support
     echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
-
-    runHook postInstall
   '';
 
   dontPatchELF = true;
