From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] python.pkgs.fenics: use with lib
Date: Sun, 07 Feb 2021 04:40:45 +0000
Message-ID: <112262.patch.8ce882c68ff5@nixpkgs.nixlore.dev>
In-Reply-To: <112262@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262/commits/8ce882c68ff5cbdef7f28efbc0e01e8d4a320387
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python.pkgs.fenics: correct licenses
---
 pkgs/development/python-modules/fenics/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fenics/default.nix b/pkgs/development/python-modules/fenics/default.nix
index 58014af2c7bc..d9e31492c418 100644
--- a/pkgs/development/python-modules/fenics/default.nix
+++ b/pkgs/development/python-modules/fenics/default.nix
@@ -53,10 +53,9 @@ buildPythonPackage rec {
 
   doCheck = false; # Tries to orte_ess_init and call ssh to localhost
 
-  meta = {
+  meta = with lib; {
     description = "Python bindings for the DOLFIN FEM compiler";
     homepage = "https://fenicsproject.org/";
-    platforms = lib.platforms.all;
-    license = lib.licenses.lgpl3;
+    license = with licenses; [ lgpl3Plus ];
   };
 }
