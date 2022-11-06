From: =?utf-8?q?Ho=C3=A0ng_Minh_Th=E1=BA=AFng?= <p@banphim.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synfigstudio: bring back intltool in nativeBuildInputs
Date: Sun, 06 Nov 2022 16:21:07 +0000
Message-ID: <199866.patch.2198cc9b7a06@nixpkgs.nixlore.dev>
In-Reply-To: <199866@nixpkgs.nixlore.dev>
References: <199866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199866/commits/2198cc9b7a06060f267e2822f127da95d3db67a0
X-GitHub-Login: myguidingstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix synfigstudio compilation issue caused by commit 0734f54ef262ad642eec1166a416bae86779ed9f (treewide: move pkg-config, autoreconfHook, intltool to nativeBuildInputs).

That commit removed intltool from synfigstudio's buildInputs but didn't add it back to nativeBuildInputs as it should, therefore this commit does the missing thing.
---
 pkgs/applications/graphics/synfigstudio/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/synfigstudio/default.nix b/pkgs/applications/graphics/synfigstudio/default.nix
index c87a71fdf6c7..52c3fa3bae4e 100644
--- a/pkgs/applications/graphics/synfigstudio/default.nix
+++ b/pkgs/applications/graphics/synfigstudio/default.nix
@@ -103,6 +103,7 @@ stdenv.mkDerivation {
     pkg-config
     autoreconfHook
     gettext
+    intltool
     wrapGAppsHook
   ];
   buildInputs = [
