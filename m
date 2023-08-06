From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib.systems.examples: use four component triples for embedded
Date: Sun, 06 Aug 2023 09:53:16 +0000
Message-ID: <247490.patch.8fec22fb7816@nixpkgs.nixlore.dev>
In-Reply-To: <247490@nixpkgs.nixlore.dev>
References: <247490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247490/commits/8fec22fb78167caf50950103aa129b775969ea5f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to a [change in gnu-config] we no longer have to rely on
gnu-config interpreting `none` as a vendor and nixpkgs as a kernel.
Instead we can specify a four component triple that corresponds to how
nixpkgs interprets the shortened one because gnu-config now accepts
them (the long form at least).

As a result, we also need to make sure that an up to date gnu-config is
used for the affected platforms (everything with kernel none).

Reference #165836.

[change in gnu-config]: https://git.savannah.gnu.org/cgit/config.git/commit/?id=998ba1414387b4ce1a519be234e1609bc7912e0c
---
 lib/systems/examples.nix      | 22 +++++++++++-----------
 pkgs/stdenv/cross/default.nix |  2 +-
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 8d9c09561ddb..68575270fc2f 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -124,22 +124,22 @@ rec {
   riscv32 = riscv "32";
 
   riscv64-embedded = {
-    config = "riscv64-none-elf";
+    config = "riscv64-unknown-none-elf";
     libc = "newlib";
   };
 
   riscv32-embedded = {
-    config = "riscv32-none-elf";
+    config = "riscv32-unknown-none-elf";
     libc = "newlib";
   };
 
   mips64-embedded = {
-    config = "mips64-none-elf";
+    config = "mips64-unknown-none-elf";
     libc = "newlib";
   };
 
   mips-embedded = {
-    config = "mips-none-elf";
+    config = "mips-unknown-none-elf";
     libc = "newlib";
   };
 
@@ -153,7 +153,7 @@ rec {
   };
 
   rx-embedded = {
-    config = "rx-none-elf";
+    config = "rx-unknown-none-elf";
     libc = "newlib";
   };
 
@@ -189,11 +189,11 @@ rec {
   };
 
   arm-embedded = {
-    config = "arm-none-eabi";
+    config = "arm-unknown-none-eabi";
     libc = "newlib";
   };
   armhf-embedded = {
-    config = "arm-none-eabihf";
+    config = "arm-unknown-none-eabihf";
     libc = "newlib";
     # GCC8+ does not build without this
     # (https://www.mail-archive.com/gcc-bugs@gcc.gnu.org/msg552339.html):
@@ -204,22 +204,22 @@ rec {
   };
 
   aarch64-embedded = {
-    config = "aarch64-none-elf";
+    config = "aarch64-unknown-none-elf";
     libc = "newlib";
   };
 
   aarch64be-embedded = {
-    config = "aarch64_be-none-elf";
+    config = "aarch64_be-unknown-none-elf";
     libc = "newlib";
   };
 
   ppc-embedded = {
-    config = "powerpc-none-eabi";
+    config = "powerpc-unknown-none-eabi";
     libc = "newlib";
   };
 
   ppcle-embedded = {
-    config = "powerpcle-none-eabi";
+    config = "powerpcle-unknown-none-eabi";
     libc = "newlib";
   };
 
diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index cf6a55fec208..b5e8ec7f4905 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -80,7 +80,7 @@ in lib.init bootStages ++ [
              (hostPlatform.isLinux && !buildPlatform.isLinux)
              [ buildPackages.patchelf ]
         ++ lib.optional
-             (let f = p: !p.isx86 || builtins.elem p.libc [ "musl" "wasilibc" "relibc" ] || p.isiOS || p.isGenode;
+             (let f = p: !p.isx86 || builtins.elem p.libc [ "musl" "wasilibc" "relibc" ] || p.isiOS || p.isGenode || p.isNone;
                in f hostPlatform && !(f buildPlatform) )
              buildPackages.updateAutotoolsGnuConfigScriptsHook
         ;
