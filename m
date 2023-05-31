From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/33] lib/tests/triples.nix: add *-*-uefi exception
Date: Wed, 31 May 2023 16:54:19 +0000
Message-ID: <235230.patch.014902ce4b4f@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/014902ce4b4fa9fbe725e553de88e50e35155a9c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix |  3 +++
 lib/systems/inspect.nix |  1 +
 lib/systems/parse.nix   |  8 +++++++-
 lib/tests/triples.nix   | 13 +++++++++++++
 4 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index f6e92890b298..432351879842 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -53,6 +53,9 @@ let
     # Redox
     "x86_64-redox"
 
+    # UEFI
+    "x86_64-uefi" "i686-uefi" "aarch64-uefi"
+
     # WASI
     "wasm64-wasi" "wasm32-wasi"
 
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 8aba8f891371..f4c29e49f00c 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -85,6 +85,7 @@ rec {
     isGhcjs        = { kernel = kernels.ghcjs; };
     isGenode       = { kernel = kernels.genode; };
     isNone         = { kernel = kernels.none; };
+    isUefi         = { kernel = kernels.uefi; };
 
     isAndroid      = [ { abi = abis.android; } { abi = abis.androideabi; } ];
     isGnu          = with abis; map (a: { abi = a; }) [ gnuabi64 gnuabin32 gnu gnueabi gnueabihf gnuabielfv1 gnuabielfv2 ];
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index f45d402d3e06..81a1e7064621 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -318,6 +318,7 @@ rec {
     ghcjs    = { execFormat = unknown; families = { }; };
     genode   = { execFormat = elf;     families = { }; };
     mmixware = { execFormat = unknown; families = { }; };
+    uefi     = { execFormat = pe;      families = { }; };
   } // { # aliases
     # 'darwin' is the kernel for all of them. We choose macOS by default.
     darwin = kernels.macos;
@@ -396,7 +397,7 @@ rec {
     uclibceabihf = { float = "hard"; inherit (uclibc) kernels; };
     uclibc       = { kernels = [ "linux" ]; };
 
-    "" = { kernels = [ "darwin" "freebsd12" "freebsd13" "freebsd" "genode" "solaris2" "solaris" "ghcjs" "mmixware" "netbsd" "none" "" "openbsd" "redox" "wasi" ]; };
+    "" = { kernels = [ "darwin" "freebsd12" "freebsd13" "freebsd" "genode" "solaris2" "solaris" "ghcjs" "mmixware" "netbsd" "none" "" "openbsd" "redox" "uefi" "wasi" ]; };
 
     # in gnu-config triples, this abi is actually the empty string "" rather than "-unknown"
     unknown =
@@ -452,6 +453,11 @@ rec {
       "javascript-unknown-ghcjs".  You tried to create
       "${cpu.name}-${vendor.name}-${kernel.name}-${abi.name}"
       '';
+    assert with components;
+      isUefi components
+      && (!(vendor.name == "unknown" || vendor.name == "") ||
+          !(cpu.name == "aarch64" || isx86_64 components || isx86_32 components))
+        -> throw "{x86_64,i686,aarch64}-unknown-uefi are nixpkgs-specific exceptions; no other uefi triples are currently allowed";
     setType "system" components;
 
   mkSkeletonFromList = l: {
diff --git a/lib/tests/triples.nix b/lib/tests/triples.nix
index 4f7a32cae53c..f322626f2c02 100644
--- a/lib/tests/triples.nix
+++ b/lib/tests/triples.nix
@@ -79,6 +79,19 @@ let
       # We have been shipping Broadcom VC4 forks of gcc/binutils
       # using nonstandard triples since 4aa1ffae041bb9c65eb3067e9dbaaa70710ed100
       (canonicalize v) != "vc4-elf"
+
+      # These are the triples used by LLVM, and a patch to recognize
+      # them has been submitted to (but not accepted by) gnu-config:
+      #
+      # https://lists.gnu.org/archive/html/config-patches/2023-10/msg00013.html
+      #
+      # In order to not further delay
+      # https://github.com/NixOS/nixpkgs/pull/231951 we are adding
+      # these as exceptions, hoping that a future version-bump of
+      # gnu-config will allow us to remove the exceptions.
+      && (canonicalize v) != "x86_64-unknown-uefi"
+      && (canonicalize v) != "i686-unknown-uefi"
+      && (canonicalize v) != "aarch64-unknown-uefi"
     ))
   ];
 in {
