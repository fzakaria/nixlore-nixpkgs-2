From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python3Packages.numba: relax numpy version bounds
Date: Wed, 23 Mar 2022 14:04:39 +0000
Message-ID: <165452.patch.8fbc6dca17c6@nixpkgs.nixlore.dev>
In-Reply-To: <165452@nixpkgs.nixlore.dev>
References: <165452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165452/commits/8fbc6dca17c62059be5b09b018eef3443badcb32
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numba/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index d2204b34fb6e..3a1192d46789 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -22,11 +22,12 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
+    # numpy
     substituteInPlace setup.py \
-      --replace "1.21" "1.22"
+      --replace "1.22" "2"
 
     substituteInPlace numba/__init__.py \
-      --replace "(1, 20)" "(1, 21)"
+      --replace "(1, 21)" "(2, 0)"
   '';
 
   NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${lib.getDev libcxx}/include/c++/v1";
