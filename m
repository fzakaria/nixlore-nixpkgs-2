From: "davlum" <david.lum91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update pkgs/development/compilers/idris2/default.nix
Date: Fri, 05 Jun 2020 16:11:38 +0000
Message-ID: <89548.patch.ac21bcbe2725@nixpkgs.nixlore.dev>
In-Reply-To: <89548@nixpkgs.nixlore.dev>
References: <89548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89548/commits/ac21bcbe272592b75c0281c80ed0e7f82bcbb795
X-GitHub-Login: davlum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/development/compilers/idris2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
index 53648fec492c..98780550e1dd 100644
--- a/pkgs/development/compilers/idris2/default.nix
+++ b/pkgs/development/compilers/idris2/default.nix
@@ -22,7 +22,8 @@ stdenv.mkDerivation rec {
     patchShebangs --build tests
   '';
 
-  makeFlags =
+  makeFlags = [ "PREFIX=$(out)" ]
+    ++ stdenv.lib.optional stdenv.isDarwin "OS=";
     if builtins.currentSystem == "x86_64-darwin"
     then [ "PREFIX=$(out)" "OS=" ]
     else [ "PREFIX=$(out)" ];
@@ -45,4 +46,3 @@ stdenv.mkDerivation rec {
     platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];
   };
 }
-
