From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] varnishPackages.*: fix and update digest module
Date: Mon, 26 Jul 2021 01:47:21 +0000
Message-ID: <131537.patch.d0d171cadc33@nixpkgs.nixlore.dev>
In-Reply-To: <131537@nixpkgs.nixlore.dev>
References: <131537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131537/commits/d0d171cadc3350a262042767ab06ddd6e7f7c649
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/varnish/digest.nix   |  2 +-
 pkgs/servers/varnish/packages.nix | 12 ++++++------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/varnish/digest.nix b/pkgs/servers/varnish/digest.nix
index 3f5c6aa43816..31aaad835bdb 100644
--- a/pkgs/servers/varnish/digest.nix
+++ b/pkgs/servers/varnish/digest.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, varnish, libmhash, docutils, version, sha256 }:
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, varnish, libmhash, docutils, coreutils, version, sha256 }:
 
 stdenv.mkDerivation rec {
   pname = "${varnish.name}-digest";
diff --git a/pkgs/servers/varnish/packages.nix b/pkgs/servers/varnish/packages.nix
index c8afc50e4982..647247acafd1 100644
--- a/pkgs/servers/varnish/packages.nix
+++ b/pkgs/servers/varnish/packages.nix
@@ -1,26 +1,26 @@
 { callPackage, varnish60, varnish65, fetchFromGitHub }: {
-  varnish60Packages = {
+  varnish60Packages = rec {
     varnish = varnish60;
     digest  = callPackage ./digest.nix {
-      varnish = varnish60;
+      inherit varnish;
       version = "libvmod-digest-1.0.2";
       sha256 = "0jwkqqalydn0pwfdhirl5zjhbc3hldvhh09hxrahibr72fgmgpbx";
     };
     dynamic = callPackage ./dynamic.nix  {
-      varnish = varnish60;
+      inherit varnish;
       version = "0.4";
       sha256 = "1n94slrm6vn3hpymfkla03gw9603jajclg84bjhwb8kxsk3rxpmk";
     };
   };
-  varnish65Packages = {
+  varnish65Packages = rec {
     varnish = varnish65;
     digest  = callPackage ./digest.nix {
-      varnish = varnish65;
+      inherit varnish;
       version = "6.6";
       sha256 = "0n33g8ml4bsyvcvl5lk7yng1ikvmcv8dd6bc1mv2lj4729pp97nn";
     };
     dynamic = callPackage ./dynamic.nix  {
-      varnish = varnish65;
+      inherit varnish;
       version = "2.3.1";
       sha256 = "060vkba7jwcvx5704hh6ds0g0kfzpkdrg8548frvkrkz2s5j9y88";
     };
