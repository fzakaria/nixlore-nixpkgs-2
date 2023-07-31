From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helvum: fix cross
Date: Mon, 31 Jul 2023 16:05:17 +0000
Message-ID: <246376.patch.a7cd1508443d@nixpkgs.nixlore.dev>
In-Reply-To: <246376@nixpkgs.nixlore.dev>
References: <246376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246376/commits/a7cd1508443d6275e7b0de7a37976d595023f774
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/helvum/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/helvum/default.nix b/pkgs/applications/audio/helvum/default.nix
index c293c3384d57..72f91b9031ae 100644
--- a/pkgs/applications/audio/helvum/default.nix
+++ b/pkgs/applications/audio/helvum/default.nix
@@ -12,8 +12,10 @@
 , pipewire
 , pkg-config
 , rustPlatform
+, rust
 , rustc
 , stdenv
+, writeText
 }:
 
 stdenv.mkDerivation rec {
@@ -43,15 +45,26 @@ stdenv.mkDerivation rec {
     cargo
     rustc
     rustPlatform.bindgenHook
+    gtk4 # for native gtk-update-icon-cache
+    desktop-file-utils # update-desktop-database
   ];
 
   buildInputs = [
-    desktop-file-utils
     glib
     gtk4
     pipewire
   ];
 
+  mesonFlags =
+    let
+      # ERROR: 'rust' compiler binary not defined in cross or native file
+      crossFile = writeText "cross-file.conf" ''
+        [binaries]
+        rust = [ 'rustc', '--target', '${rust.toRustTargetSpec stdenv.hostPlatform}' ]
+      '';
+    in
+    lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ "--cross-file=${crossFile}" ];
+
   meta = with lib; {
     description = "A GTK patchbay for pipewire";
     homepage = "https://gitlab.freedesktop.org/pipewire/helvum";
