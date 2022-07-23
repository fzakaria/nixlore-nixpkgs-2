From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] gnome.file-roller: Fix build with Nautilus 43.beta
Date: Sat, 23 Jul 2022 17:38:00 +0000
Message-ID: <182618.patch.526f7860ca45@nixpkgs.nixlore.dev>
In-Reply-To: <182618@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618/commits/526f7860ca4594ddb6a05f592515851ea532663d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/apps/file-roller/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/apps/file-roller/default.nix b/pkgs/desktops/gnome/apps/file-roller/default.nix
index a39df566c9c2..abd417d2c230 100644
--- a/pkgs/desktops/gnome/apps/file-roller/default.nix
+++ b/pkgs/desktops/gnome/apps/file-roller/default.nix
@@ -44,6 +44,13 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.gnome.org/GNOME/file-roller/-/commit/d8461bbad8226d101beb02c2695a2f66cea675df.patch";
       sha256 = "OKEZGijiIYDMiyuLqyHHrnTw88p+0hwkt6liufv3T74=";
     })
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/file-roller/-/commit/5cfaa00f04130084e42548abb2226c1c2e378e48.patch";
+      sha256 = "/3ceT7fv/L9tV5kQwmiBBDL2AOjhjoPUT3AgVLk/q98=";
+      excludes = [
+        "default.nix"
+      ];
+    })
   ];
 
   LANG = "en_US.UTF-8"; # postinstall.py
@@ -74,7 +81,7 @@ stdenv.mkDerivation rec {
     nautilus
   ];
 
-  PKG_CONFIG_LIBNAUTILUS_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/lib/nautilus/extensions-4";
+  PKG_CONFIG_LIBNAUTILUS_EXTENSION_4_EXTENSIONDIR = "${placeholder "out"}/lib/nautilus/extensions-4";
 
   postPatch = ''
     chmod +x postinstall.py # patchShebangs requires executable file
