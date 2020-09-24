From: "yihuang" <yi.codeplayer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] support multiple major version of go package
Date: Thu, 24 Sep 2020 09:30:37 +0000
Message-ID: <98632.patch.0b67e21b3b72@nixpkgs.nixlore.dev>
In-Reply-To: <98632@nixpkgs.nixlore.dev>
References: <98632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98632/commits/0b67e21b3b72444242604bbf4e5d9799ba1da28e
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix #98604
---
 .../go-packages/generic/default.nix           | 61 +++++++++++++------
 1 file changed, 43 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
index 5c54e04652f7..965511e52733 100644
--- a/pkgs/development/go-packages/generic/default.nix
+++ b/pkgs/development/go-packages/generic/default.nix
@@ -48,26 +48,51 @@ let
 
   removeExpr = refs: ''remove-references-to ${lib.concatMapStrings (ref: " -t ${ref}") refs}'';
 
+  fetchsrc = fetch:
+    if fetch.type == "git" then
+      fetchgit {
+        inherit (fetch) url rev sha256;
+      }
+    else if fetch.type == "hg" then
+      fetchhg {
+        inherit (fetch) url rev sha256;
+      }
+    else if fetch.type == "bzr" then
+      fetchbzr {
+        inherit (fetch) url rev sha256;
+      }
+    else if fetch.type == "FromGitHub" then
+      fetchFromGitHub {
+        inherit (fetch) owner repo rev sha256;
+      }
+    else abort "Unrecognized package fetch type: ${fetch.type}";
+
   dep2src = goDep:
-    {
+    let main = fetchsrc goDep.fetch;
+        otherMajorVersions = map (v: {
+          src = fetchsrc v.fetch;
+          inherit (v) majorVersion;
+        }) (goDep.otherMajorVersions or []);
+        combined = stdenv.mkDerivation {
+          inherit (main) name;
+          unpackPhase = "true";
+          unpackCmd = "cp -r $curSrc/* ./";
+          buildPhase = ''
+            unpackFile "${main}"
+          '' + lib.flip lib.concatMapStrings otherMajorVersions (drv: ''
+            mkdir ./${drv.majorVersion}
+            cd ./${drv.majorVersion}
+            unpackFile "${drv.src}"
+            cd ..
+          '');
+          installPhase =''
+            mkdir $out
+            cp -r ./* $out/
+          '';
+        };
+    in {
       inherit (goDep) goPackagePath;
-      src = if goDep.fetch.type == "git" then
-        fetchgit {
-          inherit (goDep.fetch) url rev sha256;
-        }
-      else if goDep.fetch.type == "hg" then
-        fetchhg {
-          inherit (goDep.fetch) url rev sha256;
-        }
-      else if goDep.fetch.type == "bzr" then
-        fetchbzr {
-          inherit (goDep.fetch) url rev sha256;
-        }
-      else if goDep.fetch.type == "FromGitHub" then
-        fetchFromGitHub {
-          inherit (goDep.fetch) owner repo rev sha256;
-        }
-      else abort "Unrecognized package fetch type: ${goDep.fetch.type}";
+      src = if otherMajorVersions == [] then main else combined;
     };
 
   importGodeps = { depsFile }:
