From: "Avraham Appel" <aappel248@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpactor: slight refactor
Date: Tue, 12 Sep 2023 20:17:05 +0000
Message-ID: <254817.patch.36b078192177@nixpkgs.nixlore.dev>
In-Reply-To: <254817@nixpkgs.nixlore.dev>
References: <254817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254817/commits/36b07819217742b1922f108e2da7dc36f3c9fb09
X-GitHub-Login: avrahamappel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current installPhase for phpactor creates a symlink to the phpactor
executable. This is broken on MacOS as the PHP shebang points to a
script instead of an actual binary (see
https://stackoverflow.com/questions/67100831/macos-shebang-with-absolute-path-not-working).

Added `makeBinaryWrapper` to `nativeBuildInputs`, and updated
`installPhase` to use `makeWrapper` instead of `ln -s`.
---
 pkgs/development/tools/phpactor/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
index 9ef68c5d5cd0..a1ed21baf5e1 100644
--- a/pkgs/development/tools/phpactor/default.nix
+++ b/pkgs/development/tools/phpactor/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenvNoCC, fetchFromGitHub, php, phpPackages }:
+{ lib, stdenvNoCC, fetchFromGitHub, makeBinaryWrapper, php, phpPackages }:
 
 let
   version = "2023.06.17";
@@ -51,6 +51,10 @@ stdenvNoCC.mkDerivation {
   pname = "phpactor";
   inherit src version;
 
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
   buildInputs = [
     php
   ];
@@ -63,7 +67,8 @@ stdenvNoCC.mkDerivation {
     mkdir -p $out/share/php/phpactor $out/bin
     cp -r . $out/share/php/phpactor
     cp -r ${vendor}/vendor $out/share/php/phpactor
-    ln -s $out/share/php/phpactor/bin/phpactor $out/bin/phpactor
+    makeWrapper ${php}/bin/php "$out/bin/phpactor" \
+      --add-flags $out/share/php/phpactor/bin/phpactor
 
     runHook postInstall
   '';
