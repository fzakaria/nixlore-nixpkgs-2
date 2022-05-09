From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-inform7: fix cross eval
Date: Mon, 09 May 2022 15:55:24 +0000
Message-ID: <172211.patch.efe6bef3b63a@nixpkgs.nixlore.dev>
In-Reply-To: <172211@nixpkgs.nixlore.dev>
References: <172211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172211/commits/efe6bef3b63a58112c0fe3152edb4933ca5d78d9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't fix cross-compilation, but it makes it at least get so
far as trying to build.
---
 pkgs/applications/editors/gnome-inform7/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/gnome-inform7/default.nix b/pkgs/applications/editors/gnome-inform7/default.nix
index 534466db8d78..509eee06e2be 100644
--- a/pkgs/applications/editors/gnome-inform7/default.nix
+++ b/pkgs/applications/editors/gnome-inform7/default.nix
@@ -22,12 +22,12 @@ let
       pkg-config
       docbook2x
       docbook-xsl-nons
+      wrapGAppsHook
     ];
     buildInputs = [
       gtk3
       gobject-introspection
       vala gtk-doc
-      wrapGAppsHook
     ];
   });
 
