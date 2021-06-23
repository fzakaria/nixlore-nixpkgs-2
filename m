From: "Ate Eskola" <ajieskola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Third patch of improvements from SuperSandro2000
Date: Wed, 23 Jun 2021 16:33:47 +0000
Message-ID: <127932.patch.faebde490ed1@nixpkgs.nixlore.dev>
In-Reply-To: <127932@nixpkgs.nixlore.dev>
References: <127932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127932/commits/faebde490ed1d5261b60ba311287d2f1fafa8934
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dmd/sourcebuild.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dmd/sourcebuild.nix b/pkgs/development/compilers/dmd/sourcebuild.nix
index e738116b50a5..e1d384e316e5 100644
--- a/pkgs/development/compilers/dmd/sourcebuild.nix
+++ b/pkgs/development/compilers/dmd/sourcebuild.nix
@@ -19,6 +19,7 @@ let
     });
   };
 
+  bits = builtins.toString stdenv.hostPlatform.parsed.cpu.bits;
 in
 
 stdenv.mkDerivation rec {
@@ -65,7 +66,10 @@ stdenv.mkDerivation rec {
       sha256 = "0nxzkrd1rzj44l83j7jj90yz2cv01na8vn9d116ijnm85jl007b4";
     })}
 
-  '' + ''
+  '' + postPatch;
+
+  postPatch =
+  ''
     patchShebangs .
 
   '' + lib.optionalString (version == "2.092.1") ''
@@ -95,7 +99,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ gdb curl tzdata ]
     ++ lib.optional stdenv.isDarwin [ Foundation gdb ];
 
-  bits = builtins.toString stdenv.hostPlatform.parsed.cpu.bits;
+
   osname = if stdenv.isDarwin then
     "osx"
   else
