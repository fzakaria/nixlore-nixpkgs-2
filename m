From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] groonga: 12.0.7 -> 12.1.0
Date: Sun, 18 Dec 2022 14:42:09 +0000
Message-ID: <206713.patch.7cf75b51005a@nixpkgs.nixlore.dev>
In-Reply-To: <206713@nixpkgs.nixlore.dev>
References: <206713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206713/commits/7cf75b51005a45dfcfe5355af3266e345bac1549
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove autoreconfHook to fix
```
checking whether the compiler supports GNU C++... yes
checking whether g++ accepts -g... yes
checking for g++ option to enable C++11 features... none needed
checking dependency style of g++... none
./configure: line 6599: syntax error near unexpected token `fi'
./configure: line 6599: `fi'
error: builder for '/nix/store/wicc0ap5yiyac5pa4dr7gjcfy7xxmzm2-groonga-12.1.0.drv' failed with exit code 2;
       last 10 log lines:
       > checking for sys/stat.h... yes
       > checking for sys/types.h... yes
       > checking for unistd.h... yes
       > checking whether byte ordering is bigendian... no
       > checking whether the compiler supports GNU C++... yes
       > checking whether g++ accepts -g... yes
       > checking for g++ option to enable C++11 features... none needed
       > checking dependency style of g++... none
       > ./configure: line 6599: syntax error near unexpected token `fi'
       > ./configure: line 6599: `fi'
       For full logs, run 'nix log /nix/store/wicc0ap5yiyac5pa4dr7gjcfy7xxmzm2-groonga-12.1.0.drv'.
```

Remove preConfigure to fix
```
building
build flags: SHELL=/nix/store/jjv9n1pac9mh10digkdkgs3h2l1l9vng-bash-5.1-p16/bin/bash
cd "." && /nix/store/jjv9n1pac9mh10digkdkgs3h2l1l9vng-bash-5.1-p16/bin/bash version-gen.sh
 cd . && /nix/store/jjv9n1pac9mh10digkdkgs3h2l1l9vng-bash-5.1-p16/bin/bash /build/groonga-12.1.0/missing automake-1.16 --foreign Makefile
/build/groonga-12.1.0/missing: line 81: automake-1.16: command not found
WARNING: 'automake-1.16' is missing on your system.
         You should only need it if you modified 'Makefile.am' or
         'configure.ac' or m4 files included by 'configure.ac'.
         The 'automake' program is part of the GNU Automake package:
         <https://www.gnu.org/software/automake>
         It also requires GNU Autoconf, GNU m4 and Perl in order to run:
         <https://www.gnu.org/software/autoconf>
         <https://www.gnu.org/software/m4/>
         <https://www.perl.org/>
make: *** [Makefile:553: Makefile.in] Error 127
error: builder for '/nix/store/2w9biv4363f43azz3r4vfxwifwih5giy-groonga-12.1.0.drv' failed with exit code 2;
       last 10 log lines:
       > WARNING: 'automake-1.16' is missing on your system.
       >          You should only need it if you modified 'Makefile.am' or
       >          'configure.ac' or m4 files included by 'configure.ac'.
       >          The 'automake' program is part of the GNU Automake package:
       >          <https://www.gnu.org/software/automake>
       >          It also requires GNU Autoconf, GNU m4 and Perl in order to run:
       >          <https://www.gnu.org/software/autoconf>
       >          <https://www.gnu.org/software/m4/>
       >          <https://www.perl.org/>
       > make: *** [Makefile:553: Makefile.in] Error 127
       For full logs, run 'nix log /nix/store/2w9biv4363f43azz3r4vfxwifwih5giy-groonga-12.1.0.drv'.
```
---
 pkgs/servers/search/groonga/default.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/search/groonga/default.nix b/pkgs/servers/search/groonga/default.nix
index 7b7717828e17..914981e7defe 100644
--- a/pkgs/servers/search/groonga/default.nix
+++ b/pkgs/servers/search/groonga/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, autoreconfHook, mecab, kytea, libedit, pkg-config, libxcrypt
+{ lib, stdenv, fetchurl, mecab, kytea, libedit, pkg-config, libxcrypt
 , suggestSupport ? false, zeromq, libevent, msgpack, openssl
 , lz4Support  ? false, lz4
 , zlibSupport ? true, zlib
@@ -7,25 +7,20 @@
 stdenv.mkDerivation rec {
 
   pname = "groonga";
-  version = "12.0.7";
+  version = "12.1.0";
 
   src = fetchurl {
     url    = "https://packages.groonga.org/source/groonga/${pname}-${version}.tar.gz";
-    sha256 = "sha256-Eaei4Zi0Rg9zu7DInLAcaRo8Fyu2mqBblcYNRaS46c8=";
+    sha256 = "sha256-pLU1ifcm8jfqr9jQMjNbccNprDz6uZ9zNcXRJ5IBOdc=";
   };
 
-  preConfigure = ''
-    # To avoid problems due to libc++abi 11 using `#include <version>`.
-    rm version
-  '';
-
   buildInputs = with lib;
      [ mecab kytea libedit openssl libxcrypt ]
     ++ optional lz4Support lz4
     ++ optional zlibSupport zlib
     ++ optionals suggestSupport [ zeromq libevent msgpack ];
 
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  nativeBuildInputs = [ pkg-config ];
 
   configureFlags = with lib;
        optional zlibSupport "--with-zlib"
@@ -38,7 +33,7 @@ stdenv.mkDerivation rec {
     homepage    = "https://groonga.org/";
     description = "An open-source fulltext search engine and column store";
     license     = licenses.lgpl21;
-    maintainers = [ maintainers.ericsagnes ];
+    maintainers = with maintainers; [ ericsagnes ivan ];
     platforms   = platforms.unix;
     longDescription = ''
       Groonga is an open-source fulltext search engine and column store.
