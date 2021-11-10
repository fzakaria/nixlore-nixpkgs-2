From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhall-packages: format
Date: Wed, 10 Nov 2021 19:06:24 +0000
Message-ID: <145397.patch.56bc9b74229d@nixpkgs.nixlore.dev>
In-Reply-To: <145397@nixpkgs.nixlore.dev>
References: <145397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145397/commits/56bc9b74229d98a9a042bb12e267b745f6e2fafd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/dhall-packages.nix | 42 +++++++++++++------------------
 1 file changed, 18 insertions(+), 24 deletions(-)

diff --git a/pkgs/top-level/dhall-packages.nix b/pkgs/top-level/dhall-packages.nix
index 1910cb372741..7f06d6482f4f 100644
--- a/pkgs/top-level/dhall-packages.nix
+++ b/pkgs/top-level/dhall-packages.nix
@@ -1,6 +1,6 @@
 { lib
 , newScope
-, overrides ? (self: super: {})
+, overrides ? (self: super: { })
 }:
 
 let
@@ -8,38 +8,32 @@ let
     let
       callPackage = newScope self;
 
-      buildDhallPackage =
-        callPackage ../development/interpreters/dhall/build-dhall-package.nix { };
+      buildDhallPackage = callPackage ../development/interpreters/dhall/build-dhall-package.nix { };
 
-      buildDhallGitHubPackage =
-        callPackage ../development/interpreters/dhall/build-dhall-github-package.nix { };
+      buildDhallGitHubPackage = callPackage ../development/interpreters/dhall/build-dhall-github-package.nix { };
 
-      buildDhallDirectoryPackage =
-        callPackage ../development/interpreters/dhall/build-dhall-directory-package.nix { };
+      buildDhallDirectoryPackage = callPackage ../development/interpreters/dhall/build-dhall-directory-package.nix { };
 
-      buildDhallUrl =
-        callPackage ../development/interpreters/dhall/build-dhall-url.nix { };
+      buildDhallUrl = callPackage ../development/interpreters/dhall/build-dhall-url.nix { };
 
     in
-      { inherit
-          callPackage
-          buildDhallPackage
-          buildDhallGitHubPackage
-          buildDhallDirectoryPackage
-          buildDhallUrl
+    {
+      inherit
+        callPackage
+        buildDhallPackage
+        buildDhallGitHubPackage
+        buildDhallDirectoryPackage
+        buildDhallUrl
         ;
 
-        lib = import ../development/dhall-modules/lib.nix { inherit lib; };
+      lib = import ../development/dhall-modules/lib.nix { inherit lib; };
 
-        dhall-grafana =
-          callPackage ../development/dhall-modules/dhall-grafana.nix { };
+      dhall-grafana = callPackage ../development/dhall-modules/dhall-grafana.nix { };
 
-        dhall-kubernetes =
-          callPackage ../development/dhall-modules/dhall-kubernetes.nix { };
+      dhall-kubernetes = callPackage ../development/dhall-modules/dhall-kubernetes.nix { };
 
-        Prelude =
-          callPackage ../development/dhall-modules/Prelude.nix { };
-      };
+      Prelude = callPackage ../development/dhall-modules/Prelude.nix { };
+    };
 
 in
-  lib.fix' (lib.extends overrides packages)
+lib.fix' (lib.extends overrides packages)
