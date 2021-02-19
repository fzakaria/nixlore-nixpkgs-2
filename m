From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] firefox: switch to rust 1.49
Date: Fri, 19 Feb 2021 14:09:01 +0000
Message-ID: <113686.patch.431997e9511f@nixpkgs.nixlore.dev>
In-Reply-To: <113686@nixpkgs.nixlore.dev>
References: <113686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113686/commits/431997e9511f5cac0cc01637fa566baff6d9bb56
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, firefox-esr doesn't even get rebuilt.

This version switching is a bit inconsistent with the way we do it
for NSS, but somehow... it felt better (?) to write this way.
Anyway, I don't mind if someone improves it; I mainly wanted to
fix Firefox quickly with minimal risk of breaking other stuff.
---
 .../networking/browsers/firefox/packages.nix     | 16 ++++++++++------
 pkgs/top-level/all-packages.nix                  |  1 -
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index 2d3f539189f3..9f52e1912f35 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -1,11 +1,11 @@
-{ config, stdenv, lib, callPackage, fetchurl, nss_3_44 }:
+{ config, stdenv, lib, callPackage, fetchurl, rustPackages_1_44, rustPackages_1_49 }:
 
 let
-  common = opts: callPackage (import ./common.nix opts) {};
+  commonCP = opts: callPackage (import ./common.nix opts);
 in
 
 rec {
-  firefox = common rec {
+  firefox = commonCP rec {
     pname = "firefox";
     ffversion = "85.0";
     src = fetchurl {
@@ -27,9 +27,11 @@ rec {
       attrPath = "firefox-unwrapped";
       versionKey = "ffversion";
     };
-  };
+  }
+  { inherit (rustPackages_1_49) cargo rustc; }
+  ;
 
-  firefox-esr-78 = common rec {
+  firefox-esr-78 = commonCP rec {
     pname = "firefox-esr";
     ffversion = "78.7.0esr";
     src = fetchurl {
@@ -51,5 +53,7 @@ rec {
       attrPath = "firefox-esr-78-unwrapped";
       versionKey = "ffversion";
     };
-  };
+  }
+  { inherit (rustPackages_1_44) cargo rustc; }
+  ;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a50a1310ed6..02cb1f1e67e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20626,7 +20626,6 @@ in
 
   firefoxPackages = recurseIntoAttrs (callPackage ../applications/networking/browsers/firefox/packages.nix {
     callPackage = pkgs.newScope {
-      inherit (rustPackages_1_44) cargo rustc;
       libpng = libpng_apng;
       python = python2;
       gnused = gnused_422;
