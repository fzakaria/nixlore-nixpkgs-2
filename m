From: "wunderbrick" <wunderbrick@lambdafuzz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Run nixfmt to satisfy editorconfig-checker
Date: Mon, 01 Mar 2021 19:40:16 +0000
Message-ID: <114777.patch.6f8f37c24d54@nixpkgs.nixlore.dev>
In-Reply-To: <114777@nixpkgs.nixlore.dev>
References: <114777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114777/commits/6f8f37c24d54a3401177f0ef18869754061332e3
X-GitHub-Login: wunderbrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/eww/default.nix        | 25 +++++++++----------
 .../misc/eww/nightly-rust-platform.nix        |  7 +++---
 2 files changed, 15 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/misc/eww/default.nix b/pkgs/applications/misc/eww/default.nix
index d9e9df2ad98c..f8419fffa81f 100644
--- a/pkgs/applications/misc/eww/default.nix
+++ b/pkgs/applications/misc/eww/default.nix
@@ -1,14 +1,13 @@
-{ lib, stdenv, callPackage
-, fetchFromGitHub, pkgconfig, rustPlatform
-, glib, cairo, pango
-, atk, gdk_pixbuf, gtk3-x11
-}:
+{ lib, stdenv, callPackage, fetchFromGitHub, pkgconfig, rustPlatform, glib
+, cairo, pango, atk, gdk_pixbuf, gtk3-x11 }:
 
 let
-  mkRustPlatform = callPackage ./nightly-rust-platform.nix {};
-  rustPlatform = mkRustPlatform { date = "2020-10-28"; channel = "nightly"; };
-in
-rustPlatform.buildRustPackage rec {
+  mkRustPlatform = callPackage ./nightly-rust-platform.nix { };
+  rustPlatform = mkRustPlatform {
+    date = "2020-10-28";
+    channel = "nightly";
+  };
+in rustPlatform.buildRustPackage rec {
   pname = "eww";
   version = "unstable-2021-02-26";
 
@@ -28,18 +27,18 @@ rustPlatform.buildRustPackage rec {
   # For the files Cargo nightly will put in $HOME
   preConfigure = ''
     export HOME=$(mktemp -d)
-    '';
+  '';
 
   meta = with lib; {
     homepage = "https://elkowar.github.io/eww/main/";
     description = "ElKowar's widgeting system written in Rust";
     longDescription = ''
-    Eww (ElKowar's Wacky Widgets, pronounced with sufficient amounts of disgust) is a widgeting system made in Rust, which lets you create your own widgets similarly to how you can in AwesomeWM. The key difference: it is independent of your window manager!
+      Eww (ElKowar's Wacky Widgets, pronounced with sufficient amounts of disgust) is a widgeting system made in Rust, which lets you create your own widgets similarly to how you can in AwesomeWM. The key difference: it is independent of your window manager!
 
-    Configured in XML and themed using CSS, it is easy to customize and provides all the flexibility you need!
+      Configured in XML and themed using CSS, it is easy to customize and provides all the flexibility you need!
     '';
     license = licenses.mit;
     maintainers = with maintainers; [ wunderbrick ];
     platforms = platforms.unix;
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/applications/misc/eww/nightly-rust-platform.nix b/pkgs/applications/misc/eww/nightly-rust-platform.nix
index 56bafb2fd685..fccceb02580d 100644
--- a/pkgs/applications/misc/eww/nightly-rust-platform.nix
+++ b/pkgs/applications/misc/eww/nightly-rust-platform.nix
@@ -9,10 +9,9 @@ let
     rev = "8c007b60731c07dd7a052cce508de3bb1ae849b4";
     sha256 = "1zybp62zz0h077zm2zmqs2wcg3whg6jqaah9hcl1gv4x8af4zhs6";
   };
-  mozilla = callPackage "${mozillaOverlay.out}/package-set.nix" {};
+  mozilla = callPackage "${mozillaOverlay.out}/package-set.nix" { };
   rustSpecific = (mozilla.rustChannelOf { inherit date channel; }).rust;
-in
-makeRustPlatform {
+in makeRustPlatform {
   cargo = rustSpecific;
   rustc = rustSpecific;
-}
\ No newline at end of file
+}
