From: "Colin Arnott" <colin@urandom.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkNextcloudDerivation: expose generic as function
Date: Sun, 05 Feb 2023 23:41:18 +0000
Message-ID: <214840.patch.75b28a6d3778@nixpkgs.nixlore.dev>
In-Reply-To: <214840@nixpkgs.nixlore.dev>
References: <214840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214840/commits/75b28a6d37785e39100ae5de77ccaa4075b8d59d
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a remediation to #212912, because it is not acceptable to introduce
pre-release versions of software into nixpkgs, it was proposed that we
allow consumers to call generic from external derivations. As such, we
have exposed it as mkNextcloudDerivation, in line with other packages.
---
 pkgs/servers/nextcloud/default.nix | 13 +++++--------
 pkgs/top-level/all-packages.nix    |  3 +--
 2 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 5db49397fdb7..aa880665c2f4 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -3,8 +3,8 @@
 , nextcloud29Packages
 }:
 
-let
-  generic = {
+rec {
+  mkNextcloudDerivation = {
     version, hash
   , eol ? false, extraVulnerabilities ? []
   , packages
@@ -40,19 +40,16 @@ let
         ++ (optional eol "Nextcloud version ${version} is EOL");
     };
   };
-in {
-  nextcloud28 = generic {
+
+  nextcloud28 = mkNextcloudDerivation {
     version = "28.0.9";
     hash = "sha256-DZd3NkDn+A6gqTP7+L0pe/JB2ghy+hzFQ1D/F5Nmmxs=";
     packages = nextcloud28Packages;
   };
 
-  nextcloud29 = generic {
+  nextcloud29 = mkNextcloudDerivation {
     version = "29.0.5";
     hash = "sha256-x/6cYeXsMKXlmejxUqGCXfaE0w6JnbDKqIaMjWe1Oiw=";
     packages = nextcloud29Packages;
   };
-
-  # tip: get the sha with:
-  # curl 'https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2.sha256'
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9645c6d7550f..6695fde0ea8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10606,7 +10606,7 @@ with pkgs;
   grocy = callPackage ../servers/grocy { };
 
   inherit (callPackages ../servers/nextcloud {})
-    nextcloud28 nextcloud29;
+    mkNextcloudDerivation nextcloud28 nextcloud29;
 
   nextcloud28Packages = callPackage ../servers/nextcloud/packages {
     apps = lib.importJSON ../servers/nextcloud/packages/28.json;
@@ -10615,7 +10615,6 @@ with pkgs;
     apps = lib.importJSON ../servers/nextcloud/packages/29.json;
   };
 
-
   nextcloud-client = libsForQt5.callPackage ../applications/networking/nextcloud-client { };
 
   nextcloud-news-updater = callPackage ../servers/nextcloud/news-updater.nix { };
