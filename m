From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl: Build with gdbm
Date: Mon, 18 Oct 2021 16:45:40 +0000
Message-ID: <142105.patch.7a98538f4312@nixpkgs.nixlore.dev>
In-Reply-To: <142105@nixpkgs.nixlore.dev>
References: <142105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142105/commits/7a98538f43126cf8dc2bc7d9a31f11c77c5b95d5
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows using the Perl-builtin module GDBM_File
---
 pkgs/development/interpreters/perl/default.nix | 3 +++
 pkgs/top-level/all-packages.nix                | 5 ++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
index 45c12b9720c4..e43e510db746 100644
--- a/pkgs/development/interpreters/perl/default.nix
+++ b/pkgs/development/interpreters/perl/default.nix
@@ -1,6 +1,7 @@
 { config, lib, stdenv, fetchurl, fetchpatch, fetchFromGitHub, pkgs, buildPackages
 , callPackage
 , enableThreading ? true, coreutils, makeWrapper
+, enableGdbm ? true, gdbm
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -32,6 +33,8 @@ let
       optional crossCompiling "mini";
     setOutputFlags = false;
 
+    buildInputs = lib.optionals enableGdbm [ gdbm ];
+
     disallowedReferences = [ stdenv.cc ];
 
     patches =
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5bf68078618..ed3576c5b419 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -539,7 +539,10 @@ with pkgs;
             fetchurl = stdenv.fetchurlBoot;
           };
         });
-        perl = buildPackages.perl.override { fetchurl = stdenv.fetchurlBoot; };
+        perl = buildPackages.perl.override {
+          enableGdbm = false;
+          fetchurl = stdenv.fetchurlBoot;
+        };
         openssl = buildPackages.openssl.override {
           fetchurl = stdenv.fetchurlBoot;
           buildPackages = {
