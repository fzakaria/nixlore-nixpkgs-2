From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lumina.lumina: do not change the desktop name
Date: Mon, 27 Dec 2021 19:53:11 +0000
Message-ID: <152363.patch.8d29fdeaee65@nixpkgs.nixlore.dev>
In-Reply-To: <152363@nixpkgs.nixlore.dev>
References: <152363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152363/commits/8d29fdeaee65c79ff6bf8025e0018430f8d0f5ff
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lumina/lumina/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/desktops/lumina/lumina/default.nix b/pkgs/desktops/lumina/lumina/default.nix
index 87a93e5935aa..54a39ded409a 100644
--- a/pkgs/desktops/lumina/lumina/default.nix
+++ b/pkgs/desktops/lumina/lumina/default.nix
@@ -82,11 +82,6 @@ mkDerivation rec {
     # Fix installation path of lumina-sudo
     substituteInPlace src-qt5/desktop-utils/lumina-sudo/lumina-sudo.pro \
       --replace "/usr/bin" "$out/bin"
-
-    # Fix desktop files
-    for i in $(grep -lir 'OnlyShowIn=Lumina' src-qt5); do
-      substituteInPlace $i --replace 'OnlyShowIn=Lumina' 'OnlyShowIn=X-Lumina'
-    done
   '';
 
   postInstall = ''
