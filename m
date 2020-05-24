From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/36] fix squeekboard + use security.pam.services.login.enableGnomeKeyring
Date: Sun, 24 May 2020 10:52:09 +0000
Message-ID: <88767.patch.323d7d7912bd@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/323d7d7912bdf6fdd8b8aea6300ff8a87ec77895
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/phosh-ui.nix               |  2 +-
 pkgs/applications/misc/squeekboard/default.nix    | 15 ++-------------
 .../misc/squeekboard/desktop-in.patch             | 11 -----------
 3 files changed, 3 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/applications/misc/squeekboard/desktop-in.patch

diff --git a/nixos/modules/programs/phosh-ui.nix b/nixos/modules/programs/phosh-ui.nix
index f186d17747d0..0dfb56b583fd 100644
--- a/nixos/modules/programs/phosh-ui.nix
+++ b/nixos/modules/programs/phosh-ui.nix
@@ -50,7 +50,7 @@ in
       '';
     };
 
-    security.pam.services.gdm.enableGnomeKeyring = true;
+    services.gnome3.gnome-keyring.enable = true;
 
     environment.systemPackages = [
       pkgs.phoc
diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
index 97801c49a2e8..92669edde3b8 100644
--- a/pkgs/applications/misc/squeekboard/default.nix
+++ b/pkgs/applications/misc/squeekboard/default.nix
@@ -29,21 +29,10 @@ rustPlatform.buildRustPackage rec {
     owner = "Librem5";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1nrihpffr91p3ipif5k5z9vcvkwxk6qy8hp93w13s7gnwl2g93hx";
+    sha256 = "02jjc9qxzb4iw3vypqdaxzs5mc66zkfmij1yrv72h99acg5s3ncz";
   };
 
   patches = [
-    # Use absolute exec path in the desktop file.
-    # https://source.puri.sm/Librem5/squeekboard/merge_requests/352
-    ./desktop-in.patch
-
-    # Remove the unused dependency 'libcroco' the from meson.build.
-    # https://source.puri.sm/Librem5/squeekboard/merge_requests/351
-    (fetchpatch {
-      url = "https://source.puri.sm/Librem5/squeekboard/commit/f473a47eb8f394ab6f36704850e7e2bfa74ce8a1.patch";
-      sha256 = "0mlp8c38s4mbza8czf4kdg86kvqw294nbpqfk9apbl92nq0a26zr";
-    })
-
     # Add missing dependency 'gio-unix-2.0' to meson.build.
     # https://source.puri.sm/Librem5/squeekboard/-/merge_requests/356
     (fetchpatch {
@@ -72,7 +61,7 @@ rustPlatform.buildRustPackage rec {
     libxkbcommon
   ];
 
-  cargoSha256 = "063f7p2ygl07dl6cp7v0arnzqvbskxa8wll9sk25w92xnhl05p5i";
+  cargoSha256 = "00gzw703w16i81yna4winj7gi4w7a1p986ggnx48jvyi0c14mxx0";
 
   # Don't use buildRustPackage phases, only use it for rust deps setup
   configurePhase = null;
diff --git a/pkgs/applications/misc/squeekboard/desktop-in.patch b/pkgs/applications/misc/squeekboard/desktop-in.patch
deleted file mode 100644
index 6b41755b8b61..000000000000
--- a/pkgs/applications/misc/squeekboard/desktop-in.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/data/sm.puri.Squeekboard.desktop.in	2020-05-24 20:47:02.034168109 +0200
-+++ b/data/sm.puri.Squeekboard.desktop.in	2020-05-24 20:47:36.317506736 +0200
-@@ -2,7 +2,7 @@
- Name=Squeekboard
- GenericName=Squeekboard Virtual Keyboard
- Comment=Virtual Keyboard
--Exec=squeekboard
-+Exec=@bindir@/squeekboard
- Terminal=false
- Type=Application
- NoDisplay=true
