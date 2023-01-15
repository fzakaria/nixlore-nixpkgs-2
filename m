From: "Andrey Golovizin" <ag@sologoc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aegisub: add wrapGAppsHook to nativeBuildInputs
Date: Sun, 15 Jan 2023 21:24:16 +0000
Message-ID: <210988.patch.00e7a3df836e@nixpkgs.nixlore.dev>
In-Reply-To: <210988@nixpkgs.nixlore.dev>
References: <210988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210988/commits/00e7a3df836e0d2ea67ec17140d854ba23d8d69b
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the `Settings schema 'org.gtk.Settings.FileChooser' is not
installed` error when opening file dialogs.
---
 pkgs/applications/video/aegisub/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
index 6c267aad77eb..079fb1792e18 100644
--- a/pkgs/applications/video/aegisub/default.nix
+++ b/pkgs/applications/video/aegisub/default.nix
@@ -25,6 +25,7 @@
 , pcre
 , pkg-config
 , which
+, wrapGAppsHook
 , wxGTK
 , zlib
 
@@ -75,6 +76,7 @@ stdenv.mkDerivation rec {
     pkg-config
     which
     cmake
+    wrapGAppsHook
   ];
 
   buildInputs = [
