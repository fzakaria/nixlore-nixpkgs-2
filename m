From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glom: switch to postgresql_11
Date: Fri, 27 Jan 2023 17:54:26 +0000
Message-ID: <212992.patch.e66e9c8cba8d@nixpkgs.nixlore.dev>
In-Reply-To: <212992@nixpkgs.nixlore.dev>
References: <212992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212992/commits/e66e9c8cba8d0d53dd6b0b44282c7c6e3bb3f2df
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glom doesn't support versions above postgres11: https://gitlab.gnome.org/GNOME/glom/-/issues/9

Fixes #212991
---
 pkgs/applications/misc/glom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/glom/default.nix b/pkgs/applications/misc/glom/default.nix
index 47d56288ed2f..363e6fadee41 100644
--- a/pkgs/applications/misc/glom/default.nix
+++ b/pkgs/applications/misc/glom/default.nix
@@ -28,7 +28,7 @@
 , isocodes
 , gtksourceview
 , gtksourceviewmm
-, postgresql
+, postgresql_11
 , gobject-introspection
 , yelp-tools
 , wrapGAppsHook
@@ -93,7 +93,7 @@ in stdenv.mkDerivation rec {
     python3.pkgs.pygobject3
     gtksourceview
     gtksourceviewmm
-    postgresql # for pg_config
+    postgresql_11 # for pg_config
   ];
 
   enableParallelBuilding = true;
