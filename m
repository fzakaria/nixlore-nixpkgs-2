From: "Lin" <lin@fnxln.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grapejuice: move gtk3 to buildInputs
Date: Wed, 03 Aug 2022 14:16:57 +0000
Message-ID: <185020.patch.63bea374ead7@nixpkgs.nixlore.dev>
In-Reply-To: <185020@nixpkgs.nixlore.dev>
References: <185020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185020/commits/63bea374ead73891c90e0f4bfdd65d50d560144e
X-GitHub-Login: fnxln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes 'ValueError: Namespace Gtk not available'

since 71cbf3b809b5a380d3434171ba5caabffdafb919 gobject-introspection's
hook looks for gir files in buildInputs instead of nativeBuildInputs
---
 pkgs/games/grapejuice/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/grapejuice/default.nix b/pkgs/games/grapejuice/default.nix
index 08df64fb0e08..23e245149ad7 100644
--- a/pkgs/games/grapejuice/default.nix
+++ b/pkgs/games/grapejuice/default.nix
@@ -31,13 +31,13 @@ python3Packages.buildPythonApplication rec  {
     gobject-introspection
     desktop-file-utils
     glib
-    gtk3
     wrapGAppsHook
   ];
 
   buildInputs = [
     cairo
     gettext
+    gtk3
   ];
 
   propagatedBuildInputs = with python3Packages; [
