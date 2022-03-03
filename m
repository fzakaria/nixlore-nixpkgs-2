From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar: Add patch to avoid segfault
Date: Thu, 03 Mar 2022 16:15:10 +0000
Message-ID: <162650.patch.f83fd1f3ce33@nixpkgs.nixlore.dev>
In-Reply-To: <162650@nixpkgs.nixlore.dev>
References: <162650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162650/commits/f83fd1f3ce339b39fb3110e6c5830625919739d5
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

waybar segfaults at startup when a keyboard layout is used that is
somehow unknown to waybar.

See https://github.com/Alexays/Waybar/pull/1406
---
 pkgs/applications/misc/waybar/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
index 5e5e1bead5a1..ddaa9006f95c 100644
--- a/pkgs/applications/misc/waybar/default.nix
+++ b/pkgs/applications/misc/waybar/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , meson
 , pkg-config
 , ninja
@@ -39,6 +40,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-yXvT9NMXtUxr9VVLADoL6PUOMko5yFFc51zNsfHz6S4=";
   };
 
+  patches = [
+    # Note: remove for version > 0.9.9
+    (fetchpatch {
+      url = "https://github.com/Alexays/Waybar/commit/96caa9f094f26755217156a77f4d5bf4a46ce91b.patch";
+      sha256 = "sha256-p8X1JZLNHUUy7Qn1gebWVozl+55SPePlyNfJLBw0rTY=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson ninja pkg-config scdoc wrapGAppsHook
   ] ++ lib.optional withMediaPlayer gobject-introspection;
