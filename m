From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/36] upgraded pkgs + requested changes
Date: Sun, 24 May 2020 10:52:07 +0000
Message-ID: <88767.patch.683e9e4ab5e4@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/683e9e4ab5e48f3d6ea8e6e17e9d01f4a9f68b28
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/phoc/default.nix        |  6 ++----
 pkgs/applications/misc/squeekboard/default.nix | 17 +++++++++++------
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
index 99161bb9a8e4..0224b33d0ec7 100644
--- a/pkgs/applications/misc/phoc/default.nix
+++ b/pkgs/applications/misc/phoc/default.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation rec {
   pname = "phoc";
-  version = "0.1.7";
+  version = "0.1.8";
 
   src = fetchFromGitLab {
     domain = "source.puri.sm";
     owner = "Librem5";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1007kxap87h1bi79sz45lfb478d93pq0676cr5rnhbanljm1n28n";
+    sha256 = "135bpfxgpizfvhdgyl1n3b1b2gpddb8i7s2lmzfijiaa3gz8bdnq";
   };
 
   nativeBuildInputs = [
@@ -48,8 +48,6 @@ stdenv.mkDerivation rec {
     wlroots
   ];
 
-  NIX_CFLAGS_COMPILE = "-I${libdrm.dev}/include/libdrm/";
-
   mesonFlags = ["-Dembed-wlroots=disabled"];
 
   postInstall = ''
diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
index b27e0550b72f..97801c49a2e8 100644
--- a/pkgs/applications/misc/squeekboard/default.nix
+++ b/pkgs/applications/misc/squeekboard/default.nix
@@ -22,7 +22,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "squeekboard";
-  version = "1.9.1";
+  version = "1.9.2";
 
   src = fetchFromGitLab {
     domain = "source.puri.sm";
@@ -43,6 +43,13 @@ rustPlatform.buildRustPackage rec {
       url = "https://source.puri.sm/Librem5/squeekboard/commit/f473a47eb8f394ab6f36704850e7e2bfa74ce8a1.patch";
       sha256 = "0mlp8c38s4mbza8czf4kdg86kvqw294nbpqfk9apbl92nq0a26zr";
     })
+
+    # Add missing dependency 'gio-unix-2.0' to meson.build.
+    # https://source.puri.sm/Librem5/squeekboard/-/merge_requests/356
+    (fetchpatch {
+      url = "https://source.puri.sm/Librem5/squeekboard/-/merge_requests/356.patch";
+      sha256 = "1xi7h2nsrlf7szlj41kj6x1503af9svk5yj19l0q32ln3c40kgfs";
+    })
   ];
 
   nativeBuildInputs = [
@@ -51,13 +58,13 @@ rustPlatform.buildRustPackage rec {
     pkg-config
     rustc
     cargo
-    gtk3
+    glib  # for glib-compile-resources
     wayland
     makeWrapper
   ];
 
   buildInputs = [
-    gtk3
+    gtk3  # for gio-2.0
     gnome3.gnome-desktop
     wayland
     wayland-protocols
@@ -65,9 +72,7 @@ rustPlatform.buildRustPackage rec {
     libxkbcommon
   ];
 
-  cargoSha256 = "1fkhj4i2l2hdk9wvld6ryvnm1mxfwx3s555r7n42pg9f5namn1sr";
-
-  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+  cargoSha256 = "063f7p2ygl07dl6cp7v0arnzqvbskxa8wll9sk25w92xnhl05p5i";
 
   # Don't use buildRustPackage phases, only use it for rust deps setup
   configurePhase = null;
