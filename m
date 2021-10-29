From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.systems.supported: Add list of supported platforms
Date: Fri, 29 Oct 2021 20:07:36 +0000
Message-ID: <143732.patch.49295acddedc@nixpkgs.nixlore.dev>
In-Reply-To: <143732@nixpkgs.nixlore.dev>
References: <143732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143732/commits/49295acddedc767c6431a3b4d14faab151a07af0
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RFC #112 raised the question of what the source of truth is about the
platforms supported in Nixpkgs. RFC #46 specified the authoritative
source would be the Nixpkgs manual but this hasn't happened yet.

When it comes to Nixpkgs the tier list is currently only important to
determine what platforms Hydra should evaluate for. This information is
currently in `lib/systems/flake-systems.nix`. However, a manual section
as described in RFC #46 would be a second consumer, so a separate file
is warranted.

We re-introduce `lib/systems/supported.nix` as a suitable authoritative
source. A Nixpkgs manual section could be auto-generated based on this
file.
---
 lib/systems/default.nix   |  1 +
 lib/systems/supported.nix | 79 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 80 insertions(+)
 create mode 100644 lib/systems/supported.nix

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 40a2c88f32b8..ada997306477 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -8,6 +8,7 @@ rec {
   platforms = import ./platforms.nix { inherit lib; };
   examples = import ./examples.nix { inherit lib; };
   architectures = import ./architectures.nix { inherit lib; };
+  supported = import ./supported.nix { inherit lib; };
 
   /*
     Elaborated systems contain functions, which means that they don't satisfy
diff --git a/lib/systems/supported.nix b/lib/systems/supported.nix
new file mode 100644
index 000000000000..8ab907a6350b
--- /dev/null
+++ b/lib/systems/supported.nix
@@ -0,0 +1,79 @@
+# RFC #46 specified the authoritative source of platform support tiers would be
+# the Nixpkgs manual. Brief discussion in
+# [NixOS/rfcs#113](https://github.com/NixOS/rfcs/pull/113) indicated that code
+# is often a better source of truth than documentation. This file is intented
+# to be exactly that.
+
+{ lib }:
+
+let inherit (lib.systems.examples)
+      aarch64-android
+      aarch64-darwin
+      aarch64-embedded
+      aarch64-multiplatform
+      arm-embedded
+      armv7a-android-prebuilt
+      armv7l-hf-multiplatform
+      avr
+      gnu32
+      gnu64
+      i686-embedded
+      mingw32
+      mingwW64
+      mipsel-linux-gnu
+      musl64
+      powernv
+      ppc-embedded
+      ppc64
+      ppcle-embedded
+      raspberryPi
+      riscv64
+      sheevaplug
+      wasm32
+      x86_64-darwin
+      x86_64-embedded
+      x86_64-freebsd;
+in {
+  tier1 = [ gnu64 ];
+
+  tier2 = [ aarch64-multiplatform x86_64-darwin ];
+
+  # Missing:
+  # armv8*-linux, gcc + glibc
+  # armv{6,7,8}*-linux, gcc + glibc, cross-compilation
+  # aarch64-linux, gcc + glibc, cross-compilation
+  tier3 = [ armv7l-hf-multiplatform gnu32 mipsel-linux-gnu musl64 raspberryPi ];
+
+  # Missing:
+  # x86_64-linux, gcc+musl — static
+  # x86_64-linux, clang+glibc
+  # x86_64-linux, clang+glibc — llvm linker
+  # x86_64-linux — Android
+  # armv8-linux — Android
+  tier4 = [
+    aarch64-android
+    aarch64-embedded
+    arm-embedded
+    armv7a-android-prebuilt # Questionable due to the prebuiltness
+    avr
+    i686-embedded # i686-none?
+    mingw32
+    mingwW64
+    ppc-embedded
+    ppcle-embedded
+    x86_64-embedded # x86_64-none?
+  ];
+
+  # Missing:
+  # x86_64-linux, gcc+glibc — static
+  # x86_64-linux, gcc+glibc — llvm linker
+  tier5 = [];
+
+  tier6 = [ powernv wasm32 ];
+
+  # Missing:
+  # i686-darwin
+  # i686-solaris
+  # x86_64-illumos
+  tier7 = [ aarch64-darwin sheevaplug ppc64 riscv64 x86_64-freebsd ];
+}
