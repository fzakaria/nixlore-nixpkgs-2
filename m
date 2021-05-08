From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] cling: fix llvm build
Date: Sat, 08 May 2021 23:44:45 +0000
Message-ID: <122272.patch.1ac72e84d9ad@nixpkgs.nixlore.dev>
In-Reply-To: <122272@nixpkgs.nixlore.dev>
References: <122272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122272/commits/1ac72e84d9ad16efeef41b98d757612479769f42
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/cling/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index f74eaf72bd4e..73ed5b523dde 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -10,6 +10,7 @@
 , runCommandNoCC
 , llvmPackages_5
 , glibc
+, ncurses
 }:
 
 let
@@ -38,8 +39,8 @@ let
       chmod -R a+w ./tools/cling
     '';
 
-    nativeBuildInputs = [ python3 git cmake ];
-    buildInputs = [ libffi llvmPackages_5.llvm zlib ];
+    nativeBuildInputs = [ python3 git cmake llvmPackages_5.llvm.dev ];
+    buildInputs = [ libffi llvmPackages_5.llvm zlib ncurses ];
 
     strictDeps = true;
 
