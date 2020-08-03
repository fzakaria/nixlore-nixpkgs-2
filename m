From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-modules: Teach it how to proxy a goDeps attribute.
Date: Mon, 03 Aug 2020 02:58:55 +0000
Message-ID: <94585.patch.12905151e1c1@nixpkgs.nixlore.dev>
In-Reply-To: <94585@nixpkgs.nixlore.dev>
References: <94585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94585/commits/12905151e1c1a16d88c650d7c2cd7f4610c981f1
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go-modules/generic/default.nix            | 57 ++++++++++++++++++-
 1 file changed, 55 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 68a4fe8dd6ad..b74f25b0e345 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -1,4 +1,4 @@
-{ go, cacert, git, lib, removeReferencesTo, stdenv, vend }:
+{ go, cacert, git, lib, removeReferencesTo, stdenv, vend, goproxy, fetchgit, fetchhg, fetchbzr, fetchFromGithub }:
 
 { name ? "${args'.pname}-${args'.version}"
 , src
@@ -24,6 +24,9 @@
 # This is useful if any dependency contain C files.
 , runVend ? false
 
+# goDeps is a goDeps dependency file.
+, goDeps ? null
+
 , modSha256 ? null
 
 # We want parallel builds by default
@@ -53,7 +56,46 @@ let
 
   vendCommand = if runVend then "${vend}/bin/vend" else "false";
 
-  go-modules = if vendorSha256 != null then go.stdenv.mkDerivation (let modArgs = {
+  dep2src = goDep:
+    {
+      inherit (goDep) goPackagePath;
+      src = if goDep.fetch.type == "git" then
+        fetchgit {
+          inherit (goDep.fetch) url rev sha256;
+        }
+      else if goDep.fetch.type == "hg" then
+        fetchhg {
+          inherit (goDep.fetch) url rev sha256;
+        }
+      else if goDep.fetch.type == "bzr" then
+        fetchbzr {
+          inherit (goDep.fetch) url rev sha256;
+        }
+      else if goDep.fetch.type == "FromGitHub" then
+        fetchFromGitHub {
+          inherit (goDep.fetch) owner repo rev sha256;
+        }
+      else abort "Unrecognized package fetch type: ${goDep.fetch.type}";
+    };
+
+  importGodeps = { depsFile }:
+    map dep2src (import depsFile);
+
+  godeps = importGodeps { depsFile=goDeps; };
+
+  proxyCommand = if goDeps != null then "${goproxy}/bin/goproxy" else "false";
+
+  depCommand = lib.flip lib.concatMapStrings godeps ({ src, goPackagePath }: ''
+      echo ${goPackagePath}
+      mkdir tmp
+      (cd tmp; unpackFile "${src}")
+      mkdir -p "source/$(dirname "${goPackagePath}")"
+      chmod -R u+w tmp/*
+      mv tmp/* "source/${goPackagePath}"
+      rmdir tmp
+      '');
+
+  go-modules = if vendorSha256 != null || goDeps != null then go.stdenv.mkDerivation (let modArgs = {
 
     name = "${name}-go-modules";
 
@@ -88,6 +130,15 @@ let
         rm -rf vendor
       fi
 
+      if [ ${proxyCommand} != "false" ]; then 
+        export GOSUMDB=off
+        rm -rf go.sum
+        mkdir source
+        ${depCommand}
+        ${proxyCommand} &
+        export "GOPROXY=http://localhost:8080"
+      fi
+
       if [ -e vendor ]; then
         echo "vendor folder exists, please set 'vendorSha256=null;' or 'deleteVendor=true;' in your expression"
         exit 10
@@ -252,6 +303,8 @@ let
   });
 in if disabled then
   throw "${package.name} not supported for go ${go.meta.branch}"
+else if goDeps != null && vendorSha256 != null then
+  throw "${package.name} has both goDeps and vendorSha256 set which is not supported"
 else if modSha256 != null then
   lib.warn "modSha256 is deprecated and will be removed in the next release (20.09), use vendorSha256 instead" (
     import ./old.nix { inherit go cacert git lib removeReferencesTo stdenv; } args')
