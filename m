From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gcc: fix libgccjit cross: enablePlugin=true
Date: Thu, 23 Feb 2023 17:00:25 +0000
Message-ID: <217874.patch.999aab6a83b9@nixpkgs.nixlore.dev>
In-Reply-To: <217874@nixpkgs.nixlore.dev>
References: <217874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217874/commits/999aab6a83b9cc25c3bb1d1f62d1ce6a620dae0e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this commit, `pkgsCross.*.libgccjit` would fail to build.
Apparently `--enable-lang=jit` requires `--enable-plugin`, but the
configury is unaware of this requirement.  The failure mode is
difficult to diagnose; the build fails with a compile error due to
`<dlfcn.h>` not being included.

This commit adds `enablePlugin=true` and an `assert` to check for
the unsupported combination and provide feedback at eval time.
---
 pkgs/development/compilers/gcc/common/configure-flags.nix | 4 ++++
 pkgs/top-level/all-packages.nix                           | 1 +
 2 files changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index aa8ecc62e55a..111f39310a6a 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -30,6 +30,10 @@
 assert !enablePlugin -> disableGdbPlugin;
 assert langJava -> lib.versionOlder version "7";
 
+# Upstream configury does not check this requirement.  If not satisfied,
+# <dlfcn.h> will not be included, causing the build to fail.
+assert langJit -> enablePlugin;
+
 # Note [Windows Exception Handling]
 # sjlj (short jump long jump) exception handling makes no sense on x86_64,
 # it's forcably slowing programs down as it produces a constant overhead.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index faa09a9732f4..88ccaa08de4b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15537,6 +15537,7 @@ with pkgs;
     langC = false;
     profiledCompiler = false;
     langJit = true;
+    enablePlugin = true;
     enableLTO = false;
   };
 
