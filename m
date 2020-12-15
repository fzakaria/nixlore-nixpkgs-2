From: "Tom Burdick" <thomas.burdick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove wrapper scripts which required bash
Date: Tue, 15 Dec 2020 03:03:44 +0000
Message-ID: <106940.patch.769c07f8e880@nixpkgs.nixlore.dev>
In-Reply-To: <106940@nixpkgs.nixlore.dev>
References: <106940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106940/commits/769c07f8e88007f641561556f54b75ad58cb19a0
X-GitHub-Login: teburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requiring bash here meant requiring glibc

No one wants glibc with their musl
---
 pkgs/os-specific/linux/musl/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index acc9fff5b482..db044dc11a78 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -99,13 +99,12 @@ stdenv.mkDerivation rec {
     # Create 'ldd' symlink, builtin
     ln -rs $out/lib/libc.so $out/bin/ldd
 
-    # (impure) cc wrapper around musl for interactive usuage
+    # (impure) cc wrapper around musl for interactive usage is *removed*
+    # to avoid bash dependency
     for i in musl-gcc musl-clang ld.musl-clang; do
-      moveToOutput bin/$i $dev
+      rm $out/bin/$i
     done
     moveToOutput lib/musl-gcc.specs $dev
-    substituteInPlace $dev/bin/musl-gcc \
-      --replace $out/lib/musl-gcc.specs $dev/lib/musl-gcc.specs
 
     # provide 'iconv' utility, using just-built headers, libc/ldso
     $CC ${iconv_c} -o $out/bin/iconv \
