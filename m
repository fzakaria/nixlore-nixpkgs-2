From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] buildGoPackage: adapt indentation to nixpkgs
Date: Thu, 24 Sep 2020 09:30:38 +0000
Message-ID: <98632.patch.b487d14b1884@nixpkgs.nixlore.dev>
In-Reply-To: <98632@nixpkgs.nixlore.dev>
References: <98632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98632/commits/b487d14b1884cddfb7a00c984196a1740fa498c1
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go-packages/generic/default.nix           | 53 +++++++++++--------
 1 file changed, 30 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
index 965511e52733..5ddd873e0167 100644
--- a/pkgs/development/go-packages/generic/default.nix
+++ b/pkgs/development/go-packages/generic/default.nix
@@ -48,7 +48,7 @@ let
 
   removeExpr = refs: ''remove-references-to ${lib.concatMapStrings (ref: " -t ${ref}") refs}'';
 
-  fetchsrc = fetch:
+  fetchSrc = fetch:
     if fetch.type == "git" then
       fetchgit {
         inherit (fetch) url rev sha256;
@@ -68,28 +68,35 @@ let
     else abort "Unrecognized package fetch type: ${fetch.type}";
 
   dep2src = goDep:
-    let main = fetchsrc goDep.fetch;
-        otherMajorVersions = map (v: {
-          src = fetchsrc v.fetch;
-          inherit (v) majorVersion;
-        }) (goDep.otherMajorVersions or []);
-        combined = stdenv.mkDerivation {
-          inherit (main) name;
-          unpackPhase = "true";
-          unpackCmd = "cp -r $curSrc/* ./";
-          buildPhase = ''
-            unpackFile "${main}"
-          '' + lib.flip lib.concatMapStrings otherMajorVersions (drv: ''
-            mkdir ./${drv.majorVersion}
-            cd ./${drv.majorVersion}
-            unpackFile "${drv.src}"
-            cd ..
-          '');
-          installPhase =''
-            mkdir $out
-            cp -r ./* $out/
-          '';
-        };
+    let
+      otherMajorVersions = map (v: {
+        src = fetchsrc v.fetch;
+        inherit (v) majorVersion;
+      }) (goDep.otherMajorVersions or []);
+
+      main = fetchSrc goDep.fetch;
+
+      combined = stdenv.mkDerivation {
+        inherit (main) name;
+
+        unpackPhase = "true";
+
+        unpackCmd = "cp -r $curSrc/* ./";
+
+        buildPhase = ''
+          unpackFile "${main}"
+        '' + lib.flip lib.concatMapStrings otherMajorVersions (drv: ''
+          mkdir ./${drv.majorVersion}
+          cd ./${drv.majorVersion}
+          unpackFile "${drv.src}"
+          cd ..
+        '');
+
+        installPhase =''
+          mkdir $out
+          cp -r ./* $out/
+        '';
+      };
     in {
       inherit (goDep) goPackagePath;
       src = if otherMajorVersions == [] then main else combined;
