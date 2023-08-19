From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/27] lib/systems: handle Solaris properly
Date: Sat, 19 Aug 2023 01:19:12 +0000
Message-ID: <250073.patch.261d99ca7115@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/261d99ca7115f5b8dc620c4e654bfdae80201d63
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNU config (correctly) considers Solaris to be a BSD, and therefore
appends its version to the kernel name, which should be `solaris2`
not `solaris`.

This commit updates `lib/systems` to do the same.
---
 lib/systems/doubles.nix | 2 +-
 lib/systems/inspect.nix | 2 +-
 lib/systems/parse.nix   | 2 +-
 lib/tests/systems.nix   | 4 ++--
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 194eae36c0b6..f6e92890b298 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -19,7 +19,7 @@ let
     "aarch64-genode" "i686-genode" "x86_64-genode"
 
     # illumos
-    "x86_64-solaris"
+    "x86_64-solaris2"
 
     # JS
     "javascript-ghcjs"
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 022e459c3945..48347f1b9e93 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -73,7 +73,7 @@ rec {
     isMacOS        = { kernel = kernels.macos; };
     isiOS          = { kernel = kernels.ios; };
     isLinux        = { kernel = kernels.linux; };
-    isSunOS        = { kernel = kernels.solaris; };
+    isSunOS        = { kernel = kernels.solaris2; };
     isFreeBSD      = { kernel = { name = "freebsd"; }; };
     isNetBSD       = { kernel = kernels.netbsd; };
     isOpenBSD      = { kernel = kernels.openbsd; };
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 0a20b9023acd..044d494fdbbc 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -295,7 +295,7 @@ rec {
     netbsd   = { execFormat = elf;     families = { inherit bsd; }; };
     none     = { execFormat = unknown; families = { }; };
     openbsd  = { execFormat = elf;     families = { inherit bsd; }; };
-    solaris  = { execFormat = elf;     families = { }; };
+    solaris2 = { execFormat = elf;     families = { }; name = "solaris"; version = 2; };
     wasi     = { execFormat = wasm;    families = { }; };
     redox    = { execFormat = elf;     families = { }; };
     windows  = { execFormat = pe;      families = { }; };
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index e142ff307fbd..35f4f61b0f46 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -48,7 +48,7 @@ lib.runTests (
   testriscv32 = mseteq riscv32 [ "riscv32-linux" "riscv32-netbsd" "riscv32-none" ];
   testriscv64 = mseteq riscv64 [ "riscv64-linux" "riscv64-netbsd" "riscv64-none" ];
   tests390x = mseteq s390x [ "s390x-linux" "s390x-none" ];
-  testx86_64 = mseteq x86_64 [ "x86_64-linux" "x86_64-darwin" "x86_64-freebsd13" "x86_64-genode" "x86_64-redox" "x86_64-openbsd" "x86_64-netbsd" "x86_64-cygwin" "x86_64-solaris" "x86_64-windows" "x86_64-none" ];
+  testx86_64 = mseteq x86_64 [ "x86_64-linux" "x86_64-darwin" "x86_64-freebsd13" "x86_64-genode" "x86_64-redox" "x86_64-openbsd" "x86_64-netbsd" "x86_64-cygwin" "x86_64-solaris2" "x86_64-windows" "x86_64-none" ];
 
   testcygwin = mseteq cygwin [ "i686-cygwin" "x86_64-cygwin" ];
   testdarwin = mseteq darwin [ "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" ];
@@ -56,7 +56,7 @@ lib.runTests (
   testgenode = mseteq genode [ "aarch64-genode" "i686-genode" "x86_64-genode" ];
   testredox = mseteq redox [ "x86_64-redox" ];
   testgnu = mseteq gnu (linux /* ++ kfreebsd ++ ... */);
-  testillumos = mseteq illumos [ "x86_64-solaris" ];
+  testillumos = mseteq illumos [ "x86_64-solaris2" ];
   testlinux = mseteq linux [ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "loongarch64-linux" "m68k-linux" "microblaze-linux" "microblazeel-linux" "mips-linux" "mips64-linux" "mips64el-linux" "mipsel-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" ];
   testnetbsd = mseteq netbsd [ "aarch64-netbsd" "armv6l-netbsd" "armv7a-netbsd" "armv7l-netbsd" "i686-netbsd" "m68k-netbsd" "mipsel-netbsd" "powerpc-netbsd" "riscv32-netbsd" "riscv64-netbsd" "x86_64-netbsd" ];
   testopenbsd = mseteq openbsd [ "i686-openbsd" "x86_64-openbsd" ];
