From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Use `with` for meta
Date: Tue, 10 Nov 2020 14:55:59 +0000
Message-ID: <103316.patch.85db6ca8c9cc@nixpkgs.nixlore.dev>
In-Reply-To: <103316@nixpkgs.nixlore.dev>
References: <103316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103316/commits/85db6ca8c9cc21fd8ea13f8a6461d0efc0d2e99f
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/parsing/bisonc++/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/parsing/bisonc++/default.nix b/pkgs/development/tools/parsing/bisonc++/default.nix
index 1fed6e0e3a0f..c6a4fc1a068d 100644
--- a/pkgs/development/tools/parsing/bisonc++/default.nix
+++ b/pkgs/development/tools/parsing/bisonc++/default.nix
@@ -45,12 +45,12 @@ stdenv.mkDerivation rec {
     ./build install x
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     inherit version;
     description = "A parser generator like bison, but it generates C++ code";
-    license = stdenv.lib.licenses.gpl2Plus;
-    maintainers = [stdenv.lib.maintainers.raskin];
-    platforms = stdenv.lib.platforms.linux;
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ raskin ];
+    platforms = platforms.linux;
     homepage = "https://fbb-git.gitlab.io/bisoncpp/";
   };
 }
