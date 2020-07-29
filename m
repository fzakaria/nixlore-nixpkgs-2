From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nss: switch the default to 3.44
Date: Wed, 29 Jul 2020 17:16:39 +0000
Message-ID: <94184.patch.bd519bc58725@nixpkgs.nixlore.dev>
In-Reply-To: <94184@nixpkgs.nixlore.dev>
References: <94184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94184/commits/bd519bc58725e534c2fd15e4416d4d7db8946b73
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- newest Firefox needs newer version
- cacert keeps being built from newer version
This isn't such a large rebuild, perhaps surprisingly.
---
 pkgs/applications/networking/browsers/firefox/packages.nix | 6 ++++--
 pkgs/top-level/all-packages.nix                            | 7 +++++--
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index eca636863965..29ebcde49726 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -1,11 +1,11 @@
-{ config, stdenv, lib, callPackage, fetchurl, nss_3_44 }:
+{ config, stdenv, lib, callPackage, fetchurl, nss_3_44, nss_latest }:
 
 let
   common = opts: callPackage (import ./common.nix opts) {};
 in
 
 rec {
-  firefox = common rec {
+  firefox = (common rec {
     pname = "firefox";
     ffversion = "78.0.1";
     src = fetchurl {
@@ -31,6 +31,8 @@ rec {
       attrPath = "firefox-unwrapped";
       versionKey = "ffversion";
     };
+  }).override {
+    nss = nss_latest;
   };
 
   firefox-esr-68 = (common rec {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4871dc63da0..dbcce458e16f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14152,7 +14152,8 @@ in
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
-  nss = lowPrio (callPackage ../development/libraries/nss { });
+  nss = nss_3_44; # various packages had problems with 3.54: #93955
+  nss_latest = lowPrio (callPackage ../development/libraries/nss { });
   nss_3_44 = lowPrio (callPackage ../development/libraries/nss/3.44.nix { });
   nssTools = nss.tools;
 
@@ -18181,7 +18182,9 @@ in
 
   inherit (kdeFrameworks) breeze-icons;
 
-  cacert = callPackage ../data/misc/cacert { };
+  cacert = callPackage ../data/misc/cacert {
+    nss = nss_latest;
+  };
 
   caladea = callPackage ../data/fonts/caladea {};
 
