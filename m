From: "James Fleming" <james@electronic-quill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sbcl 2.1.1: Remove debug output
Date: Sun, 14 Feb 2021 18:03:30 +0000
Message-ID: <113132.patch.75e514d0d212@nixpkgs.nixlore.dev>
In-Reply-To: <113132@nixpkgs.nixlore.dev>
References: <113132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113132/commits/75e514d0d2121fabf26b7b933f68c224728487bc
X-GitHub-Login: equill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove some debug output from the patchPhase that seems to serve no
lasting purpose.
---
 pkgs/development/compilers/sbcl/2.1.1.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/compilers/sbcl/2.1.1.nix b/pkgs/development/compilers/sbcl/2.1.1.nix
index 53d2220faa75..3cbef6d9f6bc 100644
--- a/pkgs/development/compilers/sbcl/2.1.1.nix
+++ b/pkgs/development/compilers/sbcl/2.1.1.nix
@@ -21,10 +21,6 @@ stdenv.mkDerivation rec {
   buildInputs = [texinfo];
 
   patchPhase = ''
-    echo '"${version}.nixos"' > version.lisp-expr
-
-    pwd
-
     # SBCL checks whether files are up-to-date in many places..
     # Unfortunately, same timestamp is not good enough
     sed -e 's@> x y@>= x y@' -i contrib/sb-aclrepl/repl.lisp
