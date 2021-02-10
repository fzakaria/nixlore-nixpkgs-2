From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.systems: add mips-embedded
Date: Wed, 10 Feb 2021 08:18:14 +0000
Message-ID: <112627.patch.f0e69d078fc0@nixpkgs.nixlore.dev>
In-Reply-To: <112627@nixpkgs.nixlore.dev>
References: <112627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112627/commits/f0e69d078fc050d3dcaf50fc0a021a3d661200c0
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix  | 1 +
 lib/systems/examples.nix | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 07327fa22736..175ff5b0197d 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -33,6 +33,7 @@ let
     "avr-none"
     "i686-none" "x86_64-none"
     "powerpc-none"
+    "mips-none"
     "msp430-none"
     "riscv64-none" "riscv32-none"
     "vc4-none"
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 8a43b86db701..9f579b99848a 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -162,6 +162,11 @@ rec {
     libc = "newlib";
   };
 
+  mips-embedded = {
+    config = "mips-none-elf";
+    libc = "newlib";
+  };
+
   ppc-embedded = {
     config = "powerpc-none-eabi";
     libc = "newlib";
