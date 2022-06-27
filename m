From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: add corepack-wrappers
Date: Mon, 27 Jun 2022 20:17:20 +0000
Message-ID: <179376.patch.2f5bc57cb282@nixpkgs.nixlore.dev>
In-Reply-To: <179376@nixpkgs.nixlore.dev>
References: <179376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179376/commits/2f5bc57cb282e6872504079662b4a592d4d6babf
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/overrides.nix | 101 ++++++++++++-------
 1 file changed, 64 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index e18421048590..453181ecd492 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -98,6 +98,30 @@ final: prev: {
     '';
   };
 
+  corepack-wrappers = stdenv.mkDerivation {
+    pname = "corepack-wrappers";
+    inherit (nodejs) version;
+
+    nativeBuildInputs = [ nodejs ];
+
+    # No source needed
+    unpackPhase = "true";
+
+    installPhase = ''
+      mkdir -p $out/bin
+      corepack enable --install-directory $out/bin
+    '';
+
+    meta = {
+      description = "Wrappers for npm, pnpm and yarn via corepack";
+      homepage = "https://nodejs.org";
+      changelog = "https://github.com/nodejs/node/releases/tag/v${nodejs.version}";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ wmertens ];
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    };
+  };
+
   carbon-now-cli = prev.carbon-now-cli.override {
     nativeBuildInputs = [ pkgs.makeWrapper ];
     prePatch = ''
@@ -180,7 +204,7 @@ final: prev: {
   });
 
   insect = prev.insect.override (oldAttrs: {
-    nativeBuildInputs = oldAttrs.nativeBuildInputs or [] ++ [ pkgs.psc-package final.pulp ];
+    nativeBuildInputs = oldAttrs.nativeBuildInputs or [ ] ++ [ pkgs.psc-package final.pulp ];
   });
 
   intelephense = prev.intelephense.override (oldAttrs: {
@@ -216,7 +240,7 @@ final: prev: {
     '';
   };
 
-  makam =  prev.makam.override {
+  makam = prev.makam.override {
     nativeBuildInputs = [ pkgs.makeWrapper ];
     postFixup = ''
       wrapProgram "$out/bin/makam" --prefix PATH : ${lib.makeBinPath [ nodejs ]}
@@ -242,18 +266,19 @@ final: prev: {
   };
 
   mermaid-cli = prev."@mermaid-js/mermaid-cli".override (
-  if stdenv.isDarwin
-  then {}
-  else {
-    nativeBuildInputs = [ pkgs.makeWrapper ];
-    prePatch = ''
-      export PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=1
-    '';
-    postInstall = ''
-      wrapProgram $out/bin/mmdc \
-      --set PUPPETEER_EXECUTABLE_PATH ${pkgs.chromium.outPath}/bin/chromium
-    '';
-  });
+    if stdenv.isDarwin
+    then { }
+    else {
+      nativeBuildInputs = [ pkgs.makeWrapper ];
+      prePatch = ''
+        export PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=1
+      '';
+      postInstall = ''
+        wrapProgram $out/bin/mmdc \
+        --set PUPPETEER_EXECUTABLE_PATH ${pkgs.chromium.outPath}/bin/chromium
+      '';
+    }
+  );
 
   near-cli = prev.near-cli.override {
     nativeBuildInputs = with pkgs; [
@@ -312,16 +337,18 @@ final: prev: {
       sed 's/"link:/"file:/g' --in-place package.json
     '';
 
-    postInstall = let
-      pnpmLibPath = lib.makeBinPath [
-        nodejs.passthru.python
-        nodejs
-      ];
-    in ''
-      for prog in $out/bin/*; do
-        wrapProgram "$prog" --prefix PATH : ${pnpmLibPath}
-      done
-    '';
+    postInstall =
+      let
+        pnpmLibPath = lib.makeBinPath [
+          nodejs.passthru.python
+          nodejs
+        ];
+      in
+      ''
+        for prog in $out/bin/*; do
+          wrapProgram "$prog" --prefix PATH : ${pnpmLibPath}
+        done
+      '';
   };
 
   postcss-cli = prev.postcss-cli.override (oldAttrs: {
@@ -373,7 +400,7 @@ final: prev: {
     npmFlags = "--ignore-scripts";
 
     nativeBuildInputs = [ pkgs.makeWrapper ];
-    postInstall =  ''
+    postInstall = ''
       wrapProgram "$out/bin/pulp" --suffix PATH : ${lib.makeBinPath [
         pkgs.purescript
       ]}
@@ -511,19 +538,19 @@ final: prev: {
   };
 
   vega-lite = prev.vega-lite.override {
-      postInstall = ''
-        cd node_modules
-        for dep in ${final.vega-cli}/lib/node_modules/vega-cli/node_modules/*; do
-          if [[ ! -d $dep ]]; then
-            ln -s "${final.vega-cli}/lib/node_modules/vega-cli/node_modules/$dep"
-          fi
-        done
-      '';
-      passthru.tests = {
-        simple-execution = callPackage ./package-tests/vega-lite.nix {
-          inherit (final) vega-lite;
-        };
+    postInstall = ''
+      cd node_modules
+      for dep in ${final.vega-cli}/lib/node_modules/vega-cli/node_modules/*; do
+        if [[ ! -d $dep ]]; then
+          ln -s "${final.vega-cli}/lib/node_modules/vega-cli/node_modules/$dep"
+        fi
+      done
+    '';
+    passthru.tests = {
+      simple-execution = callPackage ./package-tests/vega-lite.nix {
+        inherit (final) vega-lite;
       };
+    };
   };
 
   wavedrom-cli = prev.wavedrom-cli.override {
