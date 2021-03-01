From: "wunderbrick" <wunderbrick@lambdafuzz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Remove trailing whitespaces
Date: Mon, 01 Mar 2021 19:40:15 +0000
Message-ID: <114777.patch.4fc8c60ffefc@nixpkgs.nixlore.dev>
In-Reply-To: <114777@nixpkgs.nixlore.dev>
References: <114777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114777/commits/4fc8c60ffefcc25c785c53d05cb673ce75ecd42c
X-GitHub-Login: wunderbrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/eww/default.nix        |  4 ++--
 .../misc/eww/nightly-rust-platform.nix        | 21 ++++++++++---------
 2 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/eww/default.nix b/pkgs/applications/misc/eww/default.nix
index 20ac3fad85a8..d9e9df2ad98c 100644
--- a/pkgs/applications/misc/eww/default.nix
+++ b/pkgs/applications/misc/eww/default.nix
@@ -1,10 +1,10 @@
 { lib, stdenv, callPackage
 , fetchFromGitHub, pkgconfig, rustPlatform
 , glib, cairo, pango
-, atk, gdk_pixbuf, gtk3-x11 
+, atk, gdk_pixbuf, gtk3-x11
 }:
 
-let 
+let
   mkRustPlatform = callPackage ./nightly-rust-platform.nix {};
   rustPlatform = mkRustPlatform { date = "2020-10-28"; channel = "nightly"; };
 in
diff --git a/pkgs/applications/misc/eww/nightly-rust-platform.nix b/pkgs/applications/misc/eww/nightly-rust-platform.nix
index 94f67aaec18b..56bafb2fd685 100644
--- a/pkgs/applications/misc/eww/nightly-rust-platform.nix
+++ b/pkgs/applications/misc/eww/nightly-rust-platform.nix
@@ -2,16 +2,17 @@
 
 { date, channel }:
 
-let mozillaOverlay = fetchFromGitHub {
-      owner = "mozilla";
-      repo = "nixpkgs-mozilla";
-      rev = "8c007b60731c07dd7a052cce508de3bb1ae849b4";
-      sha256 = "1zybp62zz0h077zm2zmqs2wcg3whg6jqaah9hcl1gv4x8af4zhs6";
-    };
-    mozilla = callPackage "${mozillaOverlay.out}/package-set.nix" {};
-    rustSpecific = (mozilla.rustChannelOf { inherit date channel; }).rust;
-
-in makeRustPlatform {
+let
+  mozillaOverlay = fetchFromGitHub {
+    owner = "mozilla";
+    repo = "nixpkgs-mozilla";
+    rev = "8c007b60731c07dd7a052cce508de3bb1ae849b4";
+    sha256 = "1zybp62zz0h077zm2zmqs2wcg3whg6jqaah9hcl1gv4x8af4zhs6";
+  };
+  mozilla = callPackage "${mozillaOverlay.out}/package-set.nix" {};
+  rustSpecific = (mozilla.rustChannelOf { inherit date channel; }).rust;
+in
+makeRustPlatform {
   cargo = rustSpecific;
   rustc = rustSpecific;
 }
\ No newline at end of file
