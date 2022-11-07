From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synfigstudio: add missing intltool to nativeBuildInputs
Date: Mon, 07 Nov 2022 21:46:18 +0000
Message-ID: <200095.patch.fda57931f6a3@nixpkgs.nixlore.dev>
In-Reply-To: <200095@nixpkgs.nixlore.dev>
References: <200095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200095/commits/fda57931f6a36f802c4576fe37f9f7410a341c0e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build failure due to missing depend:

    *** No intltoolize found, please install the intltool package ***

ZHF: https://github.com/NixOS/nixpkgs/issues/199919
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
