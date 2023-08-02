From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confy: noop - use fetchFromSourcehut
Date: Wed, 02 Aug 2023 07:40:37 +0000
Message-ID: <246730.patch.a50d55db3114@nixpkgs.nixlore.dev>
In-Reply-To: <246730@nixpkgs.nixlore.dev>
References: <246730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246730/commits/a50d55db311419a0b369d8b07f76dcf5327e0149
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/confy/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/confy/default.nix b/pkgs/applications/misc/confy/default.nix
index 5762864fb528..82d7267b047a 100644
--- a/pkgs/applications/misc/confy/default.nix
+++ b/pkgs/applications/misc/confy/default.nix
@@ -1,6 +1,6 @@
 { blueprint-compiler
 , desktop-file-utils
-, fetchzip
+, fetchFromSourcehut
 , gobject-introspection
 , gtk4
 , lib
@@ -18,8 +18,10 @@ stdenv.mkDerivation rec {
   pname = "confy";
   version = "0.7.0";
 
-  src = fetchzip {
-    url = "https://git.sr.ht/~fabrixxm/confy/archive/${version}.tar.gz";
+  src = fetchFromSourcehut {
+    owner = "~fabrixxm";
+    repo = "confy";
+    rev = version;
     hash = "sha256-q8WASTNbiBuKb2tPQBmUL9ji60PRAPnYOTYxnUn0MAw=";
   };
 
