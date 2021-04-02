From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome3.geary: disable failing edit_context_font test
Date: Fri, 02 Apr 2021 14:36:45 +0000
Message-ID: <118326.patch.ffe63e7156b9@nixpkgs.nixlore.dev>
In-Reply-To: <118326@nixpkgs.nixlore.dev>
References: <118326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118326/commits/ffe63e7156b9612c77fd771d630658534c214cfe
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke during the upgrade of webkitgtk to 2.32.0, reported upstream at
https://gitlab.gnome.org/GNOME/geary/-/issues/1180.

Fixes: #118309
---
 pkgs/desktops/gnome-3/misc/geary/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/gnome-3/misc/geary/default.nix b/pkgs/desktops/gnome-3/misc/geary/default.nix
index a209f2d2d9c2..ff97d34f7ce4 100644
--- a/pkgs/desktops/gnome-3/misc/geary/default.nix
+++ b/pkgs/desktops/gnome-3/misc/geary/default.nix
@@ -118,6 +118,10 @@ stdenv.mkDerivation rec {
     patchShebangs build-aux/yaml_to_json.py
 
     chmod +x desktop/geary-attach
+
+    # Drop test that breaks after webkitgtk 2.32.0 update
+    # https://gitlab.gnome.org/GNOME/geary/-/issues/1180
+    sed -i '/add_test("edit_context_font", edit_context_font);/d' test/js/composer-page-state-test.vala
   '';
 
   doCheck = true;
