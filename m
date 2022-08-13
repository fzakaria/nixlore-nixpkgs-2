From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] lib.systems: add aarch64-serenity double
Date: Sat, 13 Aug 2022 19:36:57 +0000
Message-ID: <186484.patch.b294a3e2ddfc@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484/commits/b294a3e2ddfcb912df838ec964e7da0466fc2bef
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix  | 2 +-
 lib/systems/examples.nix | 4 ++++
 lib/tests/systems.nix    | 2 +-
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 0f49f7e732aa..b44ef509bfdc 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -52,7 +52,7 @@ let
     "x86_64-redox"
 
     # Serenity
-    "x86_64-serenity"
+    "x86_64-serenity" "aarch64-serenity"
 
     # WASI
     "wasm64-wasi" "wasm32-wasi"
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index c14008eb8a7d..f6e06cd3616e 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -332,6 +332,10 @@ rec {
     config = "x86_64-pc-serenity";
   };
 
+  aarch64-serenity = {
+    config = "aarch64-pc-serenity";
+  };
+
   # Ghcjs
   ghcjs = {
     # This triple is special to GHC/Cabal/GHCJS and not recognized by autotools
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 8c703b4298eb..527844c3a5a9 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -61,7 +61,7 @@ lib.runTests (
   testnetbsd = mseteq netbsd [ "aarch64-netbsd" "armv6l-netbsd" "armv7a-netbsd" "armv7l-netbsd" "i686-netbsd" "m68k-netbsd" "mipsel-netbsd" "powerpc-netbsd" "riscv32-netbsd" "riscv64-netbsd" "x86_64-netbsd" ];
   testopenbsd = mseteq openbsd [ "i686-openbsd" "x86_64-openbsd" ];
   testwindows = mseteq windows [ "i686-cygwin" "x86_64-cygwin" "i686-windows" "x86_64-windows" ];
-  testserenity = mseteq serenity [ "x86_64-serenity" ];
+  testserenity = mseteq serenity [ "x86_64-serenity" "aarch64-serenity" ];
   testunix = mseteq unix (linux ++ darwin ++ freebsd ++ openbsd ++ netbsd ++ illumos ++ cygwin ++ redox ++ serenity);
 })
 
