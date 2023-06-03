From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] skawarePackages.buildManPages: default to new sr.ht upstream
Date: Sat, 03 Jun 2023 11:13:49 +0000
Message-ID: <235745.patch.a5da005a2b6e@nixpkgs.nixlore.dev>
In-Reply-To: <235745@nixpkgs.nixlore.dev>
References: <235745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235745/commits/a5da005a2b6eab87094d067024572c680df96438
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://skarnet.org/lists/skaware/1815.html
http://skarnet.org/lists/skaware/1816.html
http://skarnet.org/lists/skaware/1801.html
---
 .../skaware-packages/build-skaware-man-pages.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/skaware-packages/build-skaware-man-pages.nix b/pkgs/development/skaware-packages/build-skaware-man-pages.nix
index 92d8202ae95a..325f5d8f633a 100644
--- a/pkgs/development/skaware-packages/build-skaware-man-pages.nix
+++ b/pkgs/development/skaware-packages/build-skaware-man-pages.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub }:
+{ lib, stdenv, fetchFromSourcehut }:
 
 {
   # : string
@@ -14,7 +14,7 @@
   # : license
 , license ? lib.licenses.isc
   # : string
-, owner ? "flexibeast"
+, owner ? "~flexibeast"
   # : string
 , rev ? "v${version}"
 }:
@@ -22,7 +22,7 @@
 let
   manDir = "${placeholder "out"}/share/man";
 
-  src = fetchFromGitHub {
+  src = fetchFromSourcehut {
     inherit owner rev sha256;
     repo = pname;
   };
