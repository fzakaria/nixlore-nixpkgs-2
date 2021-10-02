From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdecor: fix cross compile
Date: Sat, 02 Oct 2021 23:55:39 +0000
Message-ID: <140334.patch.537d144f64b0@nixpkgs.nixlore.dev>
In-Reply-To: <140334@nixpkgs.nixlore.dev>
References: <140334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140334/commits/537d144f64b0da61f3562a7fa756b160179acba8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libdecor/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libdecor/default.nix b/pkgs/development/libraries/libdecor/default.nix
index 044f7c91b00c..25abfc34b36d 100644
--- a/pkgs/development/libraries/libdecor/default.nix
+++ b/pkgs/development/libraries/libdecor/default.nix
@@ -6,6 +6,7 @@
 , ninja
 , wayland
 , wayland-protocols
+, wayland-scanner
 , cairo
 , dbus
 , pango
@@ -21,10 +22,18 @@ stdenv.mkDerivation rec {
     owner = "jadahl";
     repo = "libdecor";
     rev = "${version}";
-    hash = "sha256:0qdg3r7k086wzszr969s0ljlqdvfqm31zpl8p5h397bw076zr6p2";
+    sha256 = "0qdg3r7k086wzszr969s0ljlqdvfqm31zpl8p5h397bw076zr6p2";
   };
 
-  nativeBuildInputs = [ meson ninja pkg-config ];
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wayland-scanner
+  ];
+
   buildInputs = [
     wayland
     wayland-protocols
