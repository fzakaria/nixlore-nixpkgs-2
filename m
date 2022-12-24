From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resholve: simplify python27 meta override using lib.addMetaAttrs
Date: Sat, 24 Dec 2022 12:19:38 +0000
Message-ID: <207555.patch.d3ef481d6a51@nixpkgs.nixlore.dev>
In-Reply-To: <207555@nixpkgs.nixlore.dev>
References: <207555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207555/commits/d3ef481d6a517323ac07b932bc7b2a453b04c859
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also re-added `openssl = null`.
---
 pkgs/development/misc/resholve/default.nix | 26 +++++++++-------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
index f2db31c351ad..7e4c1a28012f 100644
--- a/pkgs/development/misc/resholve/default.nix
+++ b/pkgs/development/misc/resholve/default.nix
@@ -1,21 +1,18 @@
 { lib
-, pkgs
-, pkgsBuildHost
+, python27
+, callPackage
 , ...
 }:
 
 let
-  python27' = (pkgsBuildHost.python27.overrideAttrs (old:
-    {
-      # Overriding `meta.knownVulnerabilities` here, see #201859 for why it exists
-      # In resholve case this should not be a security issue,
-      # since it will only be used during build, not runtime
-      meta = (old.meta or { }) // { knownVulnerabilities = [ ]; };
-    }
-  )).override {
-    self = python27';
-    pkgsBuildHost = pkgsBuildHost // { python27 = python27'; };
+  python27' = lib.addMetaAttrs {
+    # Overriding `meta.knownVulnerabilities` here, see #201859 for why it exists
+    # In resholve case this should not be a security issue,
+    # since it will only be used during build, not runtime
+    knownVulnerabilities = [ ];
+  } python27.override {
     # strip down that python version as much as possible
+    openssl = null;
     bzip2 = null;
     readline = null;
     ncurses = null;
@@ -83,9 +80,8 @@ let
     ];
     enableOptimizations = false;
   };
-  callPackage = lib.callPackageWith (pkgs // { python27 = python27'; });
-  source = callPackage ./source.nix { };
-  deps = callPackage ./deps.nix { };
+  source = callPackage ./source.nix { python27 = python27'; };
+  deps = callPackage ./deps.nix { python27 = python27'; };
 in
 rec {
   # resholve itself
