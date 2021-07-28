From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpodder: fix gtk3 wrapping
Date: Wed, 28 Jul 2021 07:14:09 +0000
Message-ID: <131784.patch.a16a4a91ab1c@nixpkgs.nixlore.dev>
In-Reply-To: <131784@nixpkgs.nixlore.dev>
References: <131784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131784/commits/a16a4a91ab1cb60d943c18349d647ae84f2c3073
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7355b2bc3d7cb11bd8764a99f31f098ef1849143)
---
 pkgs/applications/audio/gpodder/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/gpodder/default.nix b/pkgs/applications/audio/gpodder/default.nix
index 681c6ffe2810..7696858ef506 100644
--- a/pkgs/applications/audio/gpodder/default.nix
+++ b/pkgs/applications/audio/gpodder/default.nix
@@ -29,8 +29,11 @@ python3Packages.buildPythonApplication rec {
     glibcLocales
   ];
 
+  strictDeps = false;
+
   buildInputs = [
     python3
+    gtk3
     gobject-introspection
     gnome.adwaita-icon-theme
   ];
@@ -49,7 +52,6 @@ python3Packages.buildPythonApplication rec {
     eyeD3
     podcastparser
     html5lib
-    gtk3
   ];
 
   makeFlags = [
