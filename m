From: "Robert Kovacsics" <robert.kovacsics@cambridgeconsultants.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gdb: Remove unused "--disable-shared" "--enable-static"
Date: Mon, 08 Aug 2022 20:04:56 +0000
Message-ID: <185708.patch.546a99e67934@nixpkgs.nixlore.dev>
In-Reply-To: <185708@nixpkgs.nixlore.dev>
References: <185708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185708/commits/546a99e6793490e5938f0f1819e903cbd78ed127
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is unused as without the previous commit (--disable-inprocess-agent)
GDB should have failed to compile, and for pkgsStatic the
`--enable-static` should be automatically added.

These flags were added in f8741c38cd546e3ff18ce9d708de14ff2aae68ab

        binutils, gdb: Do not expose libbfd or libopcodes, and be multitarget

        There are separate derivations for these libraries and we don't want
        conflict. Multitarget is generally more useful, and will eventually
        speed up cross builds, so why not?!

        [...]
        @@ -58,10 +59,16 @@ stdenv.mkDerivation rec {
           configurePlatforms = [ "build" "host" ] ++ stdenv.lib.optional (targetPlatform != hostPlatform) "target";

           configureFlags = with stdenv.lib; [
        -    "--with-gmp=${gmp.dev}" "--with-mpfr=${mpfr.dev}" "--with-system-readline"
        -    "--with-system-zlib" "--with-expat" "--with-libexpat-prefix=${expat.dev}"
        -  ] ++ stdenv.lib.optional (!pythonSupport) "--without-python"
        -    ++ stdenv.lib.optional multitarget "--enable-targets=all";
        +    "--enable-targets=all" "--enable-64-bit-bfd"
        +    "--disable-install-libbfd"
        +    "--disable-shared" "--enable-static"
        +    "--with-system-zlib"
        +    "--with-system-readline"
        +
        +    "--with-gmp=${gmp.dev}"
        +    "--with-mpfr=${mpfr.dev}"
        +    "--with-expat" "--with-libexpat-prefix=${expat.dev}"
        +  ] ++ stdenv.lib.optional (!pythonSupport) "--without-python";

           postInstall =
             '' # Remove Info files already provided by Binutils and other packages.
        [...]
---
 pkgs/development/tools/misc/gdb/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index 6b5c2ba42f8d..0f9003bc84da 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -92,7 +92,6 @@ stdenv.mkDerivation rec {
 
     "--enable-targets=all" "--enable-64-bit-bfd"
     "--disable-install-libbfd"
-    "--disable-shared" "--enable-static"
     "--with-system-zlib"
     "--with-system-readline"
 
