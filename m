From: "James Fleming" <james@electronic-quill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sbcl: Remove substution of 'gcc' with 'cc'
Date: Wed, 17 Feb 2021 10:30:28 +0000
Message-ID: <113390.patch.6aa7dbe16116@nixpkgs.nixlore.dev>
In-Reply-To: <113390@nixpkgs.nixlore.dev>
References: <113390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113390/commits/6aa7dbe16116076ed5206fa77b0bfccd5642db65
X-GitHub-Login: equill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This substitution produces a nix-build warning, because the target
string was removed in commit 7b225df9a492977b8fff0948ce93c5ab31766f64
in 2016.

Remove the substition from the `postPatch` phase in `sbcl/common.nix`.
---
 pkgs/development/compilers/sbcl/common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/sbcl/common.nix b/pkgs/development/compilers/sbcl/common.nix
index fac39d6c2ce1..669b9bc480bd 100644
--- a/pkgs/development/compilers/sbcl/common.nix
+++ b/pkgs/development/compilers/sbcl/common.nix
@@ -40,9 +40,6 @@ stdenv.mkDerivation rec {
     sed -e '5,$d' -i contrib/sb-bsd-sockets/tests.lisp
     sed -e '5,$d' -i contrib/sb-simple-streams/*test*.lisp
 
-    # Use whatever `cc` the stdenv provides
-    substituteInPlace src/runtime/Config.x86-64-darwin --replace gcc cc
-
     substituteInPlace src/runtime/Config.x86-64-darwin \
       --replace mmacosx-version-min=10.4 mmacosx-version-min=10.5
   ''
