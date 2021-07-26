From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] varnishPackages.*: fix and update dynamic module
Date: Mon, 26 Jul 2021 01:47:19 +0000
Message-ID: <131537.patch.9c765d4534e8@nixpkgs.nixlore.dev>
In-Reply-To: <131537@nixpkgs.nixlore.dev>
References: <131537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131537/commits/9c765d4534e8b4a58c61f8fd0175c295a2bb86e4
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/varnish/dynamic.nix  |  8 ++++----
 pkgs/servers/varnish/packages.nix | 15 +++++++++++----
 2 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/varnish/dynamic.nix b/pkgs/servers/varnish/dynamic.nix
index 637380a5abd4..78fd4d106412 100644
--- a/pkgs/servers/varnish/dynamic.nix
+++ b/pkgs/servers/varnish/dynamic.nix
@@ -1,14 +1,14 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook269, pkg-config, varnish, docutils }:
+{ lib, stdenv, fetchFromGitHub, autoreconfHook269, pkg-config, varnish, docutils, version, sha256 }:
 
-stdenv.mkDerivation rec {
-  version = "0.4";
+stdenv.mkDerivation {
   pname = "${varnish.name}-dynamic";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "nigoroll";
     repo = "libvmod-dynamic";
     rev = "v${version}";
-    sha256 = "1n94slrm6vn3hpymfkla03gw9603jajclg84bjhwb8kxsk3rxpmk";
+    inherit sha256;
   };
 
   nativeBuildInputs = [ pkg-config docutils autoreconfHook269 varnish.python ];
diff --git a/pkgs/servers/varnish/packages.nix b/pkgs/servers/varnish/packages.nix
index 1932561be8ad..9876f131ff0d 100644
--- a/pkgs/servers/varnish/packages.nix
+++ b/pkgs/servers/varnish/packages.nix
@@ -1,12 +1,19 @@
-{ callPackage, varnish60, varnish65 }:
-
-{
+{ callPackage, varnish60, varnish65, fetchFromGitHub }: {
   varnish60Packages = {
     varnish = varnish60;
     digest  = callPackage ./digest.nix   { varnish = varnish60; };
-    dynamic = callPackage ./dynamic.nix  { varnish = varnish60; };
+    dynamic = callPackage ./dynamic.nix  {
+      varnish = varnish60;
+      version = "0.4";
+      sha256 = "1n94slrm6vn3hpymfkla03gw9603jajclg84bjhwb8kxsk3rxpmk";
+    };
   };
   varnish65Packages = {
     varnish = varnish65;
+    dynamic = callPackage ./dynamic.nix  {
+      varnish = varnish65;
+      version = "2.3.1";
+      sha256 = "060vkba7jwcvx5704hh6ds0g0kfzpkdrg8548frvkrkz2s5j9y88";
+    };
   };
 }
