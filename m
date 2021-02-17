From: "James Fleming" <james@electronic-quill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sbcl: Remove substitution of mmacosx-verson-min
Date: Wed, 17 Feb 2021 10:30:29 +0000
Message-ID: <113390.patch.7485a007d941@nixpkgs.nixlore.dev>
In-Reply-To: <113390@nixpkgs.nixlore.dev>
References: <113390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113390/commits/7485a007d941ca6e3f3388343869363b10b35d79
X-GitHub-Login: equill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This substition produces a nixos-build error, because the target string
was removed in commit 323891ea5964d54aba2d272ddddbf748ce353176 in 2018.

Remove the substition from the `postPatch` phase of `sbcl/common.nix`.
---
 pkgs/development/compilers/sbcl/common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/sbcl/common.nix b/pkgs/development/compilers/sbcl/common.nix
index 669b9bc480bd..207fc54d70cb 100644
--- a/pkgs/development/compilers/sbcl/common.nix
+++ b/pkgs/development/compilers/sbcl/common.nix
@@ -39,9 +39,6 @@ stdenv.mkDerivation rec {
     # Fix the tests
     sed -e '5,$d' -i contrib/sb-bsd-sockets/tests.lisp
     sed -e '5,$d' -i contrib/sb-simple-streams/*test*.lisp
-
-    substituteInPlace src/runtime/Config.x86-64-darwin \
-      --replace mmacosx-version-min=10.4 mmacosx-version-min=10.5
   ''
   + (if purgeNixReferences
     then
