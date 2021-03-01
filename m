From: "wunderbrick" <wunderbrick@lambdafuzz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove import for Rust overlay
Date: Mon, 01 Mar 2021 19:40:17 +0000
Message-ID: <114777.patch.f361275753a7@nixpkgs.nixlore.dev>
In-Reply-To: <114777@nixpkgs.nixlore.dev>
References: <114777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114777/commits/f361275753a7fbd7bf18fac4bebdfb1f88dd9032
X-GitHub-Login: wunderbrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/eww/default.nix        | 23 ++++++++++++++++---
 .../misc/eww/nightly-rust-platform.nix        | 17 --------------
 2 files changed, 20 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/applications/misc/eww/nightly-rust-platform.nix

diff --git a/pkgs/applications/misc/eww/default.nix b/pkgs/applications/misc/eww/default.nix
index f8419fffa81f..d638c03fc92a 100644
--- a/pkgs/applications/misc/eww/default.nix
+++ b/pkgs/applications/misc/eww/default.nix
@@ -1,9 +1,26 @@
-{ lib, stdenv, callPackage, fetchFromGitHub, pkgconfig, rustPlatform, glib
-, cairo, pango, atk, gdk_pixbuf, gtk3-x11 }:
+{ lib, stdenv, callPackage, fetchFromGitHub, pkgconfig, makeRustPlatform
+, rustPlatform, glib, cairo, pango, atk, gdk_pixbuf, gtk3-x11 }:
 
 let
-  mkRustPlatform = callPackage ./nightly-rust-platform.nix { };
+  mkRustPlatform =
+    { callPackage, fetchFromGitHub, makeRustPlatform, date, channel }:
+
+    let
+      mozillaOverlay = fetchFromGitHub {
+        owner = "mozilla";
+        repo = "nixpkgs-mozilla";
+        rev = "8c007b60731c07dd7a052cce508de3bb1ae849b4";
+        sha256 = "1zybp62zz0h077zm2zmqs2wcg3whg6jqaah9hcl1gv4x8af4zhs6";
+      };
+      mozilla = callPackage "${mozillaOverlay.out}/package-set.nix" { };
+      rustSpecific = (mozilla.rustChannelOf { inherit date channel; }).rust;
+    in makeRustPlatform {
+      cargo = rustSpecific;
+      rustc = rustSpecific;
+    };
+
   rustPlatform = mkRustPlatform {
+    inherit callPackage fetchFromGitHub makeRustPlatform;
     date = "2020-10-28";
     channel = "nightly";
   };
diff --git a/pkgs/applications/misc/eww/nightly-rust-platform.nix b/pkgs/applications/misc/eww/nightly-rust-platform.nix
deleted file mode 100644
index fccceb02580d..000000000000
--- a/pkgs/applications/misc/eww/nightly-rust-platform.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ callPackage, fetchFromGitHub, makeRustPlatform }:
-
-{ date, channel }:
-
-let
-  mozillaOverlay = fetchFromGitHub {
-    owner = "mozilla";
-    repo = "nixpkgs-mozilla";
-    rev = "8c007b60731c07dd7a052cce508de3bb1ae849b4";
-    sha256 = "1zybp62zz0h077zm2zmqs2wcg3whg6jqaah9hcl1gv4x8af4zhs6";
-  };
-  mozilla = callPackage "${mozillaOverlay.out}/package-set.nix" { };
-  rustSpecific = (mozilla.rustChannelOf { inherit date channel; }).rust;
-in makeRustPlatform {
-  cargo = rustSpecific;
-  rustc = rustSpecific;
-}
