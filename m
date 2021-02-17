From: "James Fleming" <james@electronic-quill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sbcl: Resume creating version.lisp-expr file
Date: Wed, 17 Feb 2021 10:30:30 +0000
Message-ID: <113390.patch.2b20453a39d3@nixpkgs.nixlore.dev>
In-Reply-To: <113390@nixpkgs.nixlore.dev>
References: <113390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113390/commits/2b20453a39d3278d97c7f224a81588c8ffd88661
X-GitHub-Login: equill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverse the recent commit that removed this line.
---
 pkgs/development/compilers/sbcl/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/sbcl/common.nix b/pkgs/development/compilers/sbcl/common.nix
index 207fc54d70cb..11ae960a5317 100644
--- a/pkgs/development/compilers/sbcl/common.nix
+++ b/pkgs/development/compilers/sbcl/common.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
   buildInputs = [texinfo];
 
   postPatch = ''
+    echo '"${version}.nixos"' > version.lisp-expr
+
     # SBCL checks whether files are up-to-date in many places..
     # Unfortunately, same timestamp is not good enough
     sed -e 's@> x y@>= x y@' -i contrib/sb-aclrepl/repl.lisp
