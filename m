From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gnome.gnome-screenshot: fix build with meson 0.61
Date: Wed, 30 Mar 2022 09:25:24 +0000
Message-ID: <166392.patch.68824fbc89d6@nixpkgs.nixlore.dev>
In-Reply-To: <166392@nixpkgs.nixlore.dev>
References: <166392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166392/commits/68824fbc89d6105cf2bf997bae51bc281d8bad52
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/core/gnome-screenshot/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/gnome/core/gnome-screenshot/default.nix b/pkgs/desktops/gnome/core/gnome-screenshot/default.nix
index a2c8f7527177..3904f1443f7d 100644
--- a/pkgs/desktops/gnome/core/gnome-screenshot/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-screenshot/default.nix
@@ -4,6 +4,7 @@
 , libxml2
 , libhandy
 , fetchurl
+, fetchpatch
 , pkg-config
 , libcanberra-gtk3
 , gtk3
@@ -27,6 +28,15 @@ stdenv.mkDerivation rec {
     sha256 = "Stt97JJkKPdCY9V5ZnPPFC5HILbnaPVGio0JM/mMlZc=";
   };
 
+  patches = [
+    # Fix build with meson 0.61
+    # https://gitlab.gnome.org/GNOME/gnome-screenshot/-/issues/186
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gnome-screenshot/-/commit/b60dad3c2536c17bd201f74ad8e40eb74385ed9f.patch";
+      sha256 = "Js83h/3xxcw2hsgjzGa5lAYFXVrt6MPhXOTh5dZTx/w=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
