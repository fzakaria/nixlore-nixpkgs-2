From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] nix: move declaration to top-level/all-packages
Date: Tue, 25 Jan 2022 07:09:05 +0000
Message-ID: <156663.patch.e4d25f9d5a76@nixpkgs.nixlore.dev>
In-Reply-To: <156663@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663/commits/e4d25f9d5a762dd4682796f2bd1b3ca8403919b8
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 4 +---
 pkgs/top-level/all-packages.nix               | 3 ++-
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 7643f9836b8a..c600bca83e79 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -43,9 +43,7 @@ let
       inherit boehmgc patches Security;
       inherit storeDir stateDir confDir;
     };
-in rec {
-  nix = nix_2_5;
-
+in {
   nix_2_3 = buildNix rec {
     version = "2.3.16";
     src = fetchurl {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea9e1340f99b..3c7d56d363c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33133,13 +33133,14 @@ with pkgs;
       stateDir = config.nix.stateDir or "/nix/var";
       inherit (darwin.apple_sdk.frameworks) Security;
       })
-    nix
     nix_2_3
     nix_2_4
     nix_2_5
     nix_2_6
     nixUnstable;
 
+  nix = nix_2_5;
+
   nixStatic = pkgsStatic.nix;
 
   nixops = callPackage ../tools/package-management/nixops { };
