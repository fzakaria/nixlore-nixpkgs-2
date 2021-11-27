From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoMoudle: refactor
Date: Sat, 27 Nov 2021 11:23:42 +0000
Message-ID: <147586.patch.5c6880f39e90@nixpkgs.nixlore.dev>
In-Reply-To: <147586@nixpkgs.nixlore.dev>
References: <147586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147586/commits/5c6880f39e9007ecfab44d21ec84d647467df643
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be possible to build go modules with specified go version.
---
 pkgs/development/go-modules/generic/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 3b645f9ce8b9..ff2cd4fbabc2 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -6,6 +6,7 @@
 , nativeBuildInputs ? []
 , passthru ? {}
 , patches ? []
+, goPackage ? go
 
 # Go linker flags, passed to go via -ldflags
 , ldflags ? []
@@ -58,6 +59,9 @@ assert (runVend == true && proxyVendor == true) -> throw "can't use `runVend` an
 
 assert goPackagePath != "" -> throw "`goPackagePath` is not needed with `buildGoModule`";
 
+let
+  goPackage = args'.goPackage;
+in
 let
   args = removeAttrs args' [ "overrideModAttrs" "vendorSha256" ];
 
@@ -65,10 +69,10 @@ let
 
     name = "${name}-go-modules";
 
-    nativeBuildInputs = (args.nativeBuildInputs or []) ++ [ go git cacert ];
+    nativeBuildInputs = (args.nativeBuildInputs or []) ++ [ goPackage git cacert ];
 
     inherit (args) src;
-    inherit (go) GOOS GOARCH;
+    inherit (goPackage) GOOS GOARCH;
 
     patches = args.patches or [];
     preBuild = args.preBuild or "";
@@ -142,9 +146,9 @@ let
   ) // overrideModAttrs modArgs) else "";
 
   package = stdenv.mkDerivation (args // {
-    nativeBuildInputs = [ go ] ++ nativeBuildInputs;
+    nativeBuildInputs = [ goPackage ] ++ nativeBuildInputs;
 
-    inherit (go) GOOS GOARCH;
+    inherit (goPackage) GOOS GOARCH;
 
     GO111MODULE = "on";
     GOFLAGS = lib.optionals (!proxyVendor) [ "-mod=vendor" ] ++ lib.optionals (!allowGoReference) [ "-trimpath" ];
@@ -221,7 +225,7 @@ let
     '' + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
       # normalize cross-compiled builds w.r.t. native builds
       (
-        dir=$GOPATH/bin/${go.GOOS}_${go.GOARCH}
+        dir=$GOPATH/bin/${goPackage.GOOS}_${goPackage.GOARCH}
         if [[ -n "$(shopt -s nullglob; echo $dir/*)" ]]; then
           mv $dir/* $dir/..
         fi
