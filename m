From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dmd: Fix sed incompatibility on Darwin
Date: Fri, 29 Apr 2022 12:35:39 +0000
Message-ID: <170903.patch.68c8ae77e08a@nixpkgs.nixlore.dev>
In-Reply-To: <170903@nixpkgs.nixlore.dev>
References: <170903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170903/commits/68c8ae77e08afb10260f10b25e5d336037365de5
X-GitHub-Login: Panke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script expects BSD sed on Darwin, but our stdenv supplies GNU sed.
---
 pkgs/development/compilers/dmd/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
index 04dbfc0faa9e..446c1df57b16 100644
--- a/pkgs/development/compilers/dmd/default.nix
+++ b/pkgs/development/compilers/dmd/default.nix
@@ -88,6 +88,9 @@ stdenv.mkDerivation rec {
     rm dmd/test/runnable/gdb4149.d
     rm dmd/test/runnable/gdb4181.d
 
+    # We're using gnused on all platforms, this tries to use BSD sed flag formatting
+    substituteInPlace druntime/test/coverage/Makefile \
+      --replace 'freebsd osx' 'none'
   '' + lib.optionalString stdenv.isLinux ''
     substituteInPlace phobos/std/socket.d --replace "assert(ih.addrList[0] == 0x7F_00_00_01);" ""
   '' + lib.optionalString stdenv.isDarwin ''
