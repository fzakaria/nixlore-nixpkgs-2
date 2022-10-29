From: "jo!" <me@j0.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] paper-note: refactor build deps, symlink
Date: Sat, 29 Oct 2022 01:12:08 +0000
Message-ID: <198370.patch.1272ac7a524d@nixpkgs.nixlore.dev>
In-Reply-To: <198370@nixpkgs.nixlore.dev>
References: <198370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198370/commits/1272ac7a524db6f7aac1332c82f9e8b664f365cb
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moved most dependencies to nativeBuildInputs, symlink creation was typo'd.
---
 .../office/paper-note/default.nix             | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/office/paper-note/default.nix b/pkgs/applications/office/paper-note/default.nix
index 17b2ef1dd449..b1b8b38e56bd 100644
--- a/pkgs/applications/office/paper-note/default.nix
+++ b/pkgs/applications/office/paper-note/default.nix
@@ -8,7 +8,6 @@
 , python3
 , vala
 , glib
-, gtk3
 , gtk4
 , libgee
 , libadwaita
@@ -32,35 +31,33 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     meson
+    glib
     ninja
     vala
+    python3
     pkg-config
     wrapGAppsHook4
     appstream-glib
     desktop-file-utils
-  ];
-
-  buildInputs = [
-    cmake
-    glib
-    python3
-    gtk3
-    gtk4
     libadwaita
     libgee
     gtksourceview5
     blueprint-compiler
   ];
 
+  buildInputs = [
+    gtk4
+  ];
+
   postInstall = ''
-    ln -s $out/bin/io.posidon.paper $out/bin/paper
+    ln -s $out/bin/io.posidon.Paper $out/bin/paper
   '';
 
   meta = with lib; {
     description = "Take notes in Markdown";
     homepage = "https://posidon.io/paper/";
     license = licenses.gpl3;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ j0lol ];
   };
 }
\ No newline at end of file
