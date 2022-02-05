From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spruce: Fix build to use go_1_17 and teach go-module a trick.
Date: Sat, 05 Feb 2022 04:51:48 +0000
Message-ID: <158201.patch.0cc13e6e6a12@nixpkgs.nixlore.dev>
In-Reply-To: <158201@nixpkgs.nixlore.dev>
References: <158201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158201/commits/0cc13e6e6a120f4fdff2882765c41b522b6d78cc
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause of the bug here is that while the go.mod file was updated
to say 1.17, it was not actually run through go.mod 1.17, which ensures
that all deps are enumerated in the go.mod and require files. It
correctly fixes this when run - updating go.mod and go.sum

Note that since these deps are recursive child deps of the existing deps, this
hash should be stable.
---
 pkgs/development/go-modules/generic/default.nix | 16 ++++++++++++++++
 pkgs/development/tools/misc/spruce/default.nix  |  3 ++-
 pkgs/top-level/all-packages.nix                 |  4 +---
 3 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 76d0dc961c5a..30a6e461ae6a 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -26,6 +26,8 @@
 , vendorSha256
 # Whether to delete the vendor folder supplied with the source.
 , deleteVendor ? false
+# Whether to regenerate the go.mod and go.sum files with vendor
+, regenModSum ? false
 # Whether to fetch (go mod download) and proxy the vendor directory.
 # This is useful if your code depends on c code and go mod tidy does not
 # include the needed sources to build or if any dependency has case-insensitive
@@ -128,6 +130,11 @@ let
       cp -r --reflink=auto vendor $out
     ''}
 
+      ${if regenModSum then ''
+      cp go.mod --reflink=auto $out
+      cp go.sum --reflink=auto $out
+      '' else ""}
+
       runHook postInstall
     '';
 
@@ -145,6 +152,8 @@ let
 
     inherit (go) GOOS GOARCH;
 
+    go-modules = go-modules;
+
     GO111MODULE = "on";
     GOFLAGS = lib.optionals (!proxyVendor) [ "-mod=vendor" ] ++ lib.optionals (!allowGoReference) [ "-trimpath" ];
 
@@ -163,6 +172,13 @@ let
         rm -rf vendor
         cp -r --reflink=auto ${go-modules} vendor
       ''}
+
+      ${if regenModSum then ''
+        rm go.mod
+        rm go.sum
+        cp  --reflink=auto ${go-modules}/go.mod go.mod
+        cp  --reflink=auto ${go-modules}/go.sum go.sum
+      '' else ""}
     '' + ''
 
       runHook postConfigure
diff --git a/pkgs/development/tools/misc/spruce/default.nix b/pkgs/development/tools/misc/spruce/default.nix
index 16fd6cde043d..435d4b184264 100644
--- a/pkgs/development/tools/misc/spruce/default.nix
+++ b/pkgs/development/tools/misc/spruce/default.nix
@@ -12,7 +12,8 @@ buildGoModule rec {
   };
 
   deleteVendor = true;
-  vendorSha256 = "sha256-67PGSW3wV8i3mAt3rCuWbFmeOe+QhHXn2rTUmeN6YMA=";
+  regenModSum = true;
+  vendorSha256 = "sha256-XdOuKAxQbxpDfeErhJ0JyTZlMgO9EhBe8bXVoPUF2+Q=";
 
   meta = with lib; {
     description = "A BOSH template merge tool";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05307f1e9461..1bb10743c453 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15665,9 +15665,7 @@ with pkgs;
 
   spooles = callPackage ../development/libraries/science/math/spooles {};
 
-  spruce = callPackage ../development/tools/misc/spruce {
-    buildGoModule = buildGo116Module;
-  };
+  spruce = callPackage ../development/tools/misc/spruce { };
 
   sqlcheck = callPackage ../development/tools/database/sqlcheck { };
 
