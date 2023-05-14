From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib/systems: add UEFI triples
Date: Sun, 14 May 2023 23:13:03 +0000
Message-ID: <231951.patch.42cd251787b6@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951/commits/42cd251787b6c905888d52596c3ea7c487e88cde
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the new gnu-config support, we add UEFI system triples and system doubles in nixpkgs.
---
 lib/systems/doubles.nix                       |  3 +
 lib/systems/examples.nix                      | 26 ++++++++
 lib/systems/inspect.nix                       |  4 ++
 lib/systems/parse.nix                         |  3 +-
 .../libraries/gnu-config/default.nix          |  4 ++
 .../gnu-config/support-uefi-triples.patch     | 66 +++++++++++++++++++
 6 files changed, 105 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/gnu-config/support-uefi-triples.patch

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 13f029ee1f40..78dd4fc08667 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -56,6 +56,9 @@ let
 
     # Windows
     "x86_64-windows" "i686-windows"
+
+    # UEFI
+    "x86_64-uefi" "i686-uefi" "aarch64-uefi"
   ];
 
   allParsed = map parse.mkSystemFromString all;
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 0e704b7d7de0..41648ab0bc09 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -297,6 +297,32 @@ rec {
     platform = {};
   };
 
+  #
+  # UEFI
+  #
+
+  x86_64-unknown-uefi = {
+    config = "x86_64-unknown-uefi";
+    libc = null;
+    useLLVM = true;
+    linker = "lld";
+  };
+
+  i686-unknown-uefi = {
+    config = "i686-unknown-uefi";
+    libc = null;
+    useLLVM = true;
+    linker = "lld";
+  };
+
+
+  aarch64-unknown-uefi = {
+    config = "aarch64-unknown-uefi";
+    libc = null;
+    useLLVM = true;
+    linker = "lld";
+  };
+
   #
   # Windows
   #
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 022e459c3945..50f8dfa5ee91 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -91,6 +91,10 @@ rec {
     isMusl         = with abis; map (a: { abi = a; }) [ musl musleabi musleabihf muslabin32 muslabi64 ];
     isUClibc       = with abis; map (a: { abi = a; }) [ uclibc uclibceabi uclibceabihf ];
 
+    isEfiEnvironment = [
+      { kernel = kernels.uefi; }
+    ];
+
     isEfi = [
       { cpu = { family = "arm"; version = "6"; }; }
       { cpu = { family = "arm"; version = "7"; }; }
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index b69ad669e187..9f80981b040e 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -308,6 +308,7 @@ rec {
     ghcjs    = { execFormat = unknown; families = { }; };
     genode   = { execFormat = elf;     families = { }; };
     mmixware = { execFormat = unknown; families = { }; };
+    uefi     = { execFormat = pe;      families = { }; };
   } // { # aliases
     # 'darwin' is the kernel for all of them. We choose macOS by default.
     darwin = kernels.macos;
@@ -436,7 +437,7 @@ rec {
       }
       # cpu-vendor-os
       else if elemAt l 1 == "apple" ||
-              elem (elemAt l 2) [ "wasi" "redox" "mmixware" "ghcjs" "mingw32" ] ||
+              elem (elemAt l 2) [ "wasi" "redox" "mmixware" "ghcjs" "mingw32" "uefi" ] ||
               hasPrefix "freebsd" (elemAt l 2) ||
               hasPrefix "netbsd" (elemAt l 2) ||
               hasPrefix "genode" (elemAt l 2)
diff --git a/pkgs/development/libraries/gnu-config/default.nix b/pkgs/development/libraries/gnu-config/default.nix
index 0315f39c6059..06d07d3f0b58 100644
--- a/pkgs/development/libraries/gnu-config/default.nix
+++ b/pkgs/development/libraries/gnu-config/default.nix
@@ -23,6 +23,10 @@ in stdenv.mkDerivation {
   pname = "gnu-config";
   version = "2023-09-19";
 
+  patches = [
+    ./support-uefi-triples.patch
+  ];
+
   unpackPhase = ''
     runHook preUnpack
     cp ${configGuess} ./config.guess
diff --git a/pkgs/development/libraries/gnu-config/support-uefi-triples.patch b/pkgs/development/libraries/gnu-config/support-uefi-triples.patch
new file mode 100644
index 000000000000..87933f3c33df
--- /dev/null
+++ b/pkgs/development/libraries/gnu-config/support-uefi-triples.patch
@@ -0,0 +1,66 @@
+This commit causes gnu-config to recognize the *-*-uefi triples.
+
+These triples describe binaries which use the PE object file format
+and UEFI calling "convention" (which is actually a family of
+completely unrelated calling conventions, one per CPU architecture):
+
+- https://uefi.org/specs/UEFI/2.9_A/02_Overview.html#detailed-calling-convention
+- 
+https://uefi.org/specs/UEFI/2.9_A/02_Overview.html#detailed-calling-convention-1
+- 
+https://uefi.org/specs/UEFI/2.9_A/02_Overview.html#detailed-calling-convention-2
+- https://wiki.osdev.org/UEFI#Calling_Conventions
+
+This is in contrast to the *-w64-mingw32 triple of GNU-EFI, which
+uses the ELF format and cdecl calling convention:
+
+- https://wiki.osdev.org/UEFI#Calling_Conventions
+
+Because *-*-uefi uses a different object file format (everywhere)
+and calling convention (everywhere except x86_32) from
+*-w64-mingw32, the resulting binaries cannot be linked against each
+other.  This is the primary justification for introducing a new
+triple.
+
+Since gnu-config does not yet have triples for these builds, we
+might as well use the same ones already selected by LLVM.  It
+considers uefi to be an operating system:
+
+- https://reviews.llvm.org/D131594
+
+* config.sub (*-*-uefi): Recognize.
+
+Signed-off-by: Adam Joseph <adam@westernsemico.com>
+X-Disclaimer: This commit shall not be construed as the author's approval of 
+the UEFI boondoggle in any way, shape or form.
+---
+ config.sub                | 9 +++++++++
+ 1 files changed, 9 insertions(+)
+
+diff --git i/config.sub w/config.sub
+index defe52c..b2078d9 100755
+--- i/config.sub
++++ w/config.sub
+@@ -1772,6 +1772,13 @@ case $os in
+ 	sco3.2v2 | sco3.2v[4-9]* | sco5v6*)
+ 		# Don't forget version if it is 3.2v4 or newer.
+ 		;;
++       # This refers to builds using the UEFI calling convention
++       # (which depends on the architecture) and PE file format.
++       # Note that this is both a different calling convention and
++       # different file format than that of GNU-EFI
++       # (x86_64-w64-mingw32).
++       uefi)
++               ;;
+ 	none)
+ 		;;
+ 	kernel* | msvc* )
+@@ -1859,6 +1866,8 @@ case $kernel-$os-$obj in
+ 		# None (no kernel, i.e. freestanding / bare metal),
+ 		# can be paired with an machine code file format
+ 		;;
++       -uefi)
++               ;;
+ 	-*-)
+ 		# Blank kernel with real OS is always fine.
+ 		;;
