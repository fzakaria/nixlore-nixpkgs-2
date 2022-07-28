From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vte: don't use Clang when cross-compiling
Date: Thu, 28 Jul 2022 11:07:05 +0000
Message-ID: <183278.patch.41fbada364d3@nixpkgs.nixlore.dev>
In-Reply-To: <183278@nixpkgs.nixlore.dev>
References: <183278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183278/commits/41fbada364d30b6337744776d04f6933266c62ef
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross is broken when building with Clang:

	powerpc64le-unknown-linux-gnu-clang++ -Isrc/test-pastify.p -Isrc -I../src -I. -I.. -I/nix/store/1lkclcimgy0yyx7c1acq49g11jb14sz4-glib-powerpc64le-unknown-linux-gnu-2.72.3-dev/include/glib-2.0 -I/nix/store/7b3s5g8b52ng1zyy427n8vq4a70mm5c9-glib-powerpc64le-unknown-linux-gnu-2.72.3/lib/glib-2.0/include -fcolor-diagnostics -D_FILE_OFFSET_BITS=64 -O0 -std=gnu++20 -Wall -Wextra -Wcast-align -Wempty-body -Wendif-labels -Werror=init-self -Werror=missing-include-dirs -Werror=pointer-arith -Wfloat-equal -Wignored-qualifiers -Winvalid-pch -Wmisleading-indentation -Wmissing-declarations -Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-include-dirs -Wmissing-noreturn -Wno-address-of-packed-member -Wno-c99-designator -Wno-missing-field-initializers -Wno-packed -Wno-switch-enum -Wno-unused-parameter -Wshadow -Wshift-negative-value -Wsign-compare -Wstrict-aliasing=2 -Wtype-limits -Wundef -Wuninitialized -Wuninitialized -Wunused -Wunused-function -Wunused-label -Wunused-local-typedefs -Wunused-value -Wunused-variable -Wvla -Wwrite-strings -fdiagnostics-show-option -fno-common -fno-semantic-interposition -fno-strict-aliasing -Wnon-virtual-dtor -Wno-unknown-attributes -fvisibility-inlines-hidden -fvisibility=hidden -Werror=format=2 -Werror=format-nonliteral -Werror=format-security -MD -MQ src/test-pastify.p/pastify.cc.o -MF src/test-pastify.p/pastify.cc.o.d -o src/test-pastify.p/pastify.cc.o -c ../src/pastify.cc
	In file included from ../src/pastify.cc:21:
	../src/pastify.hh:21:10: fatal error: 'string' file not found
	#include <string>
	         ^~~~~~~~
	1 error generated.
	[109/210] Compiling C++ object src/test-utf8.p/utf8.cc.o
	FAILED: src/test-utf8.p/utf8.cc.o
	powerpc64le-unknown-linux-gnu-clang++ -Isrc/test-utf8.p -Isrc -I../src -I. -I.. -I/nix/store/1lkclcimgy0yyx7c1acq49g11jb14sz4-glib-powerpc64le-unknown-linux-gnu-2.72.3-dev/include/glib-2.0 -I/nix/store/7b3s5g8b52ng1zyy427n8vq4a70mm5c9-glib-powerpc64le-unknown-linux-gnu-2.72.3/lib/glib-2.0/include -fcolor-diagnostics -D_FILE_OFFSET_BITS=64 -O0 -std=gnu++20 -Wall -Wextra -Wcast-align -Wempty-body -Wendif-labels -Werror=init-self -Werror=missing-include-dirs -Werror=pointer-arith -Wfloat-equal -Wignored-qualifiers -Winvalid-pch -Wmisleading-indentation -Wmissing-declarations -Wmissing-field-initializers -Wmissing-format-attribute -Wmissing-include-dirs -Wmissing-noreturn -Wno-address-of-packed-member -Wno-c99-designator -Wno-missing-field-initializers -Wno-packed -Wno-switch-enum -Wno-unused-parameter -Wshadow -Wshift-negative-value -Wsign-compare -Wstrict-aliasing=2 -Wtype-limits -Wundef -Wuninitialized -Wuninitialized -Wunused -Wunused-function -Wunused-label -Wunused-local-typedefs -Wunused-value -Wunused-variable -Wvla -Wwrite-strings -fdiagnostics-show-option -fno-common -fno-semantic-interposition -fno-strict-aliasing -Wnon-virtual-dtor -Wno-unknown-attributes -fvisibility-inlines-hidden -fvisibility=hidden -Werror=format=2 -Werror=format-nonliteral -Werror=format-security -MD -MQ src/test-utf8.p/utf8.cc.o -MF src/test-utf8.p/utf8.cc.o.d -o src/test-utf8.p/utf8.cc.o -c ../src/utf8.cc
	In file included from ../src/utf8.cc:26:
	../src/utf8.hh:28:10: fatal error: 'cstdint' file not found
	#include <cstdint>
	         ^~~~~~~~~
	1 error generated.

Using GCC when cross-compiling to aarch64, I don't encounter the
linker errors that occur when building natively.  Since we're forced
to use GCC sometimes anyway, I've also changed to use GCC on systems
where GCC is new enough, so Clang only affects the platforms that
really need it.
---
 pkgs/top-level/all-packages.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66110b22d9a6..f1aa5328bc54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21537,8 +21537,16 @@ with pkgs;
   vsqlite = callPackage ../development/libraries/vsqlite { };
 
   vte = callPackage ../development/libraries/vte {
-    # Needs GCC ≥10 but aarch64 defaults to GCC 9.
-    stdenv = clangStdenv;
+    stdenv =
+      if stdenv.cc.isGNU && lib.versionOlder stdenv.cc.version "10" then
+        if stdenv.hostPlatform == stdenv.buildPlatform then
+          # Native builds on aarch64 fail with linker errors if GCC ≥10 is used.
+          clangStdenv
+        else
+          # Clang can't find headers when cross-compiling on Linux.
+          gcc11Stdenv
+      else
+        stdenv;
   };
 
   vte_290 = callPackage ../development/libraries/vte/2.90.nix { };
