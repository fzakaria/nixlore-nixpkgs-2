From: "James Fleming" <james@electronic-quill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sbcl-2.0.9: move patchPhase to postPatch
Date: Sun, 14 Feb 2021 18:03:31 +0000
Message-ID: <113132.patch.7cb11400ca93@nixpkgs.nixlore.dev>
In-Reply-To: <113132@nixpkgs.nixlore.dev>
References: <113132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113132/commits/7cb11400ca93443a6be0869da1472d647a4f8cb3
X-GitHub-Login: equill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename the `patchPhase` variable to `postPatch`, to enable adding
patches via the `patches` variable.
---
 pkgs/development/compilers/sbcl/2.1.1.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/sbcl/2.1.1.nix b/pkgs/development/compilers/sbcl/2.1.1.nix
index 3cbef6d9f6bc..5559fb8f9458 100644
--- a/pkgs/development/compilers/sbcl/2.1.1.nix
+++ b/pkgs/development/compilers/sbcl/2.1.1.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [texinfo];
 
-  patchPhase = ''
+  postpatch = ''
     # SBCL checks whether files are up-to-date in many places..
     # Unfortunately, same timestamp is not good enough
     sed -e 's@> x y@>= x y@' -i contrib/sb-aclrepl/repl.lisp
