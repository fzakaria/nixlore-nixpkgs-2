From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Fix fixed-output derivation hash and other minor things
Date: Fri, 07 Apr 2023 08:23:39 +0000
Message-ID: <225129.patch.21f383d94f59@nixpkgs.nixlore.dev>
In-Reply-To: <225129@nixpkgs.nixlore.dev>
References: <225129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225129/commits/21f383d94f599ad6a138755d33d7ca45ba187e28
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/phpactor/default.nix | 24 +++++++++++++--------
 pkgs/top-level/all-packages.nix             |  2 +-
 2 files changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
index 3d51c592bf22..20d9a415bd32 100644
--- a/pkgs/development/tools/phpactor/default.nix
+++ b/pkgs/development/tools/phpactor/default.nix
@@ -11,37 +11,43 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-jWZgBEaffjQ5wCStSEe+eIi7BJt6XAQFEjmq5wvW5V8=";
   };
 
-  buildInputs = [
+  nativeBuildInputs = [
     composer
     php
   ];
 
   buildPhase = ''
+    runHook preBuild
+
     patchShebangs .
     substituteInPlace composer.json \
       --replace '"config": {' '"config": { "autoloader-suffix": "Phpactor",' \
       --replace '"name": "phpactor/phpactor",' '"name": "phpactor/phpactor", "version": "${version}",'
 
-    composer dump-autoload --optimize --no-dev
     composer install --no-interaction --optimize-autoloader --no-dev
 
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/php/phpactor $out/bin
     cp -r . $out/share/php/phpactor
     ln -s $out/share/php/phpactor/bin/phpactor $out/bin/phpactor
-  '';
 
-  dontInstall = true;
+    runHook postInstall
+  '';
 
   outputHashMode = "recursive";
   outputHashAlgo = "sha256";
-  outputHash = "sha256-Vf7tuzKekbWju0Tgef3MTAMi59dDxILV4A3DSRUORts=";
+  outputHash = "sha256-kqwXaxNKCJNT/qWWqW2EUaM7BPlM4jrV+dGegD2J/uQ=";
 
-  meta = with lib; {
+  meta = {
     description = "Mainly a PHP Language Server";
     homepage = "https://github.com/phpactor/phpactor";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ryantm ];
-    platforms = platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = lib.teams.php.members ++ [ lib.maintainers.ryantm ];
   };
 
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f4dcc513fb9..89230603a813 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16755,7 +16755,7 @@ with pkgs;
   php80Extensions = recurseIntoAttrs php80.extensions;
   php80Packages = recurseIntoAttrs php80.packages;
 
-  phpactor = callPackage ../development/tools/phpactor { composer = phpPackages.composer; };
+  phpactor = callPackage ../development/tools/phpactor { inherit (__splicedPackages.phpPackages) composer; };
 
   picoc = callPackage ../development/interpreters/picoc { };
 
