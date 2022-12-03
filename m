From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gktcord4: add nativeBuildInput wrapGappsHook
Date: Sat, 03 Dec 2022 00:31:06 +0000
Message-ID: <204207.patch.512aca68d387@nixpkgs.nixlore.dev>
In-Reply-To: <204207@nixpkgs.nixlore.dev>
References: <204207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204207/commits/512aca68d38703bd2a2a86eac05b26e2b26cd7f2
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #200179 we noticed some application crashes triggered during file
uploads: "Settings schema 'org.gtk.gtk4.Settings.FileChooser' is not
installed". This appears to be because we failed to wrapGAppsHook, this
has been corrected.
---
 pkgs/applications/audio/gtkcord4/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/gtkcord4/default.nix b/pkgs/applications/audio/gtkcord4/default.nix
index f40ec45280eb..99005937a142 100644
--- a/pkgs/applications/audio/gtkcord4/default.nix
+++ b/pkgs/applications/audio/gtkcord4/default.nix
@@ -9,6 +9,7 @@
 , lib
 , pango
 , pkg-config
+, wrapGAppsHook4
 }:
 
 buildGoModule rec {
@@ -25,6 +26,7 @@ buildGoModule rec {
   nativeBuildInputs = [
     gobject-introspection
     pkg-config
+    wrapGAppsHook4
   ];
 
   buildInputs = [
@@ -42,6 +44,6 @@ buildGoModule rec {
     description = "GTK4 Discord client in Go, attempt #4.";
     homepage = "https://github.com/diamondburned/gtkcord4";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = with maintainers; [ hmenke urandom ];
   };
 }
