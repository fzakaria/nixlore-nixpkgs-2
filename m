From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk: backport fix for correctly render cursors
Date: Wed, 21 Dec 2022 15:39:04 +0000
Message-ID: <207113.patch.867b8134d861@nixpkgs.nixlore.dev>
In-Reply-To: <207113@nixpkgs.nixlore.dev>
References: <207113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207113/commits/867b8134d861091bd07502bae3ee3c164c7d5606
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/3.x.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index 282486dc88d5..c19ef3298d5b 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -80,6 +80,13 @@ stdenv.mkDerivation rec {
     ./patches/3.0-immodules.cache.patch
     ./patches/3.0-Xft-setting-fallback-compute-DPI-properly.patch
 
+    # Gtk based programs will not render cursors correctly
+    # without the following patch
+    # https://gitlab.gnome.org/GNOME/gtk/-/commit/3f1536632f682c355d0c3abe1afc80cf975c2cce
+    (fetchpatch2 {
+      url = "https://gitlab.gnome.org/GNOME/gtk/-/commit/3f1536632f682c355d0c3abe1afc80cf975c2cce.patch";
+      sha256 = "sha256-PwzsgViYDINQssflDiQN7yfOuwHm5xfpXnGusGWYNxA=";
+    })
     # Add accidentally non-dist’d build file.
     # https://gitlab.gnome.org/GNOME/gtk/-/commit/b2ad8d2abafbd94c7e58e5e1b98c92e6b6fa6d9a
     (fetchpatch2 {
