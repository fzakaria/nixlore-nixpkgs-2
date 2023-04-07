From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] Use separate derivation for vendor
Date: Fri, 07 Apr 2023 08:23:46 +0000
Message-ID: <225129.patch.517b44b74dca@nixpkgs.nixlore.dev>
In-Reply-To: <225129@nixpkgs.nixlore.dev>
References: <225129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225129/commits/517b44b74dca8ad7b7be364f1d5cffb83a8aca0c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/phpactor/default.nix | 62 +++++++++++++--------
 1 file changed, 39 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
index 8c19e66a38c7..16b370c3210a 100644
--- a/pkgs/development/tools/phpactor/default.nix
+++ b/pkgs/development/tools/phpactor/default.nix
@@ -11,31 +11,55 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-jWZgBEaffjQ5wCStSEe+eIi7BJt6XAQFEjmq5wvW5V8=";
   };
 
-  nativeBuildInputs = [
-    php.packages.composer
-  ];
+  vendor = stdenvNoCC.mkDerivation rec {
+    pname = "phpactor-vendor";
 
-  buildInputs = [
-    php
-  ];
+    inherit src version;
 
-  buildPhase = ''
-    runHook preBuild
+    dontPatchShebangs = true;
 
-    patchShebangs ./bin/phpactor
+    nativeBuildInputs = [
+      php
+    ];
 
-    substituteInPlace composer.json \
-      --replace '"config": {' '"config": { "autoloader-suffix": "Phpactor",' \
-      --replace '"name": "phpactor/phpactor",' '"name": "phpactor/phpactor", "version": "${src.rev}",'
+    buildPhase = ''
+      runHook preBuild
 
-    ${php.packages.composer}/bin/composer install --no-interaction --optimize-autoloader --no-dev --no-scripts
+      substituteInPlace composer.json \
+        --replace '"config": {' '"config": { "autoloader-suffix": "Phpactor",'
+      ${php.packages.composer}/bin/composer install --no-interaction --optimize-autoloader --no-dev --no-scripts
 
-    runHook postBuild
-  '';
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      cp -ar ./vendor $out/
+
+      runHook postInstall
+    '';
+
+    outputHashMode = "recursive";
+    outputHashAlgo = "sha256";
+    outputHash = {
+        aarch64-linux = "sha256-DeTJV0kBV83vJXgrK7qiTHxXjBQY+SNwj1HhFi48cMw=";
+        x86_64-linux = "sha256-7N6PGtk+pEzw7jsJzQ4s5jVOOiY6OW/1dAYnhOy2grE=";
+        x86_64-darwin = "sha256-IERtY7Eb1OMDagnblKMIk33Z0VO/qnhhI0UIAlTnDCY=";
+      }.${stdenvNoCC.system};
+  };
+
+  buildInputs = [
+    php
+  ];
+
+  dontBuild = true;
 
   installPhase = ''
     runHook preInstall
 
+    cp -r ${vendor}/vendor .
     mkdir -p $out/share/php/phpactor $out/bin
     cp -r . $out/share/php/phpactor
     ln -s $out/share/php/phpactor/bin/phpactor $out/bin/phpactor
@@ -43,14 +67,6 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  outputHashMode = "recursive";
-  outputHashAlgo = "sha256";
-  outputHash = {
-      aarch64-linux = "sha256-DeTJV0kBV83vJXgrK7qiTHxXjBQY+SNwj1HhFi48cMw=";
-      x86_64-linux = "sha256-2ddQ0jrNPuiiFRw9kxhnNwcA1GYKpCBlgo0/p+W/q+c=";
-      x86_64-darwin = "sha256-IERtY7Eb1OMDagnblKMIk33Z0VO/qnhhI0UIAlTnDCY=";
-    }.${stdenvNoCC.system};
-
   meta = {
     description = "Mainly a PHP Language Server";
     homepage = "https://github.com/phpactor/phpactor";
