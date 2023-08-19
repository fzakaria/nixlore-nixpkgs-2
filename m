From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/27] lib/systems: accomodate nonstandard `vc4-elf` triple
Date: Sat, 19 Aug 2023 01:19:11 +0000
Message-ID: <250073.patch.09856daea5c5@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/09856daea5c576d6d73bd2575ec583a359e51e39
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 4aa1ffae041bb9c65eb3067e9dbaaa70710ed100 we have been shipping
reverse-engineered out-of-tree forks of gcc and binutils for the
Broadcom VC4.  Upstream for those forks chose the nonstandard
`vc4-elf` triple to identify their system.  GNU config rejects this
triple (and all `vc4-*` triples).

This commit deals with the fallout from that.

Mainly this commit ensures that we are consistent in using `vc4-elf`
instead of `vc4-none`, and makes sure that parsing->unparsing
round-trips properly.
---
 lib/systems/doubles.nix                               | 4 +++-
 lib/systems/parse.nix                                 | 3 ++-
 pkgs/development/tools/misc/binutils/2.38/default.nix | 2 +-
 pkgs/development/tools/misc/binutils/default.nix      | 2 +-
 4 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 13f029ee1f40..194eae36c0b6 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -43,7 +43,9 @@ let
     "aarch64_be-none" "aarch64-none" "arm-none" "armv6l-none" "avr-none" "i686-none"
     "microblaze-none" "microblazeel-none" "mips-none" "mips64-none" "msp430-none" "or1k-none" "m68k-none"
     "powerpc-none" "powerpcle-none" "riscv32-none" "riscv64-none" "rx-none"
-    "s390-none" "s390x-none" "vc4-none" "x86_64-none"
+    "s390-none" "s390x-none"
+    "vc4-elf"  # nonstandard triple, requires many hacks
+    "x86_64-none"
 
     # OpenBSD
     "i686-openbsd" "x86_64-openbsd"
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 8a8dd3fb4eeb..0a20b9023acd 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -489,9 +489,10 @@ rec {
   kernelName = kernel:
     kernel.name + toString (kernel.version or "");
 
-  doubleFromSystem = { cpu, kernel, abi, ... }:
+  doubleFromSystem = { cpu, kernel, abi, ... }@platform:
     /**/ if abi == abis.cygnus       then "${cpu.name}-cygwin"
     else if kernel.families ? darwin then "${cpu.name}-darwin"
+    else if isVc4 platform           then "${cpu.name}-${abi.name}"  # hack for nonstandard triple
     else "${cpu.name}-${kernelName kernel}";
 
   # Convert a system into a string triple
diff --git a/pkgs/development/tools/misc/binutils/2.38/default.nix b/pkgs/development/tools/misc/binutils/2.38/default.nix
index 1194cbeb2453..ad51854881f2 100644
--- a/pkgs/development/tools/misc/binutils/2.38/default.nix
+++ b/pkgs/development/tools/misc/binutils/2.38/default.nix
@@ -39,7 +39,7 @@ let
       url = "mirror://gnu/binutils/binutils-${version}.tar.bz2";
       sha256 = "sha256-Bw7HHPB3pqWOC5WfBaCaNQFTeMLYpR6Q866r/jBZDvg=";
     };
-    vc4-none = fetchFromGitHub {
+    vc4-elf = fetchFromGitHub {
       owner = "itszor";
       repo = "binutils-vc4";
       rev = "708acc851880dbeda1dd18aca4fd0a95b2573b36";
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index fe9ec6a865f9..9057087b7838 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -40,7 +40,7 @@ let
       url = "mirror://gnu/binutils/binutils-${version}.tar.bz2";
       hash = "sha256-+CmOsVOks30RLpRapcsoUAQLzyaj6mW1pxXIOv4F5Io=";
     };
-    vc4-none = fetchFromGitHub {
+    vc4-elf = fetchFromGitHub {
       owner = "itszor";
       repo = "binutils-vc4";
       rev = "708acc851880dbeda1dd18aca4fd0a95b2573b36";
