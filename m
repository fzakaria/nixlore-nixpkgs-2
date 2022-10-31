From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] linux_xanmod_latest: 6.0.0 -> 6.0.6
Date: Mon, 31 Oct 2022 18:04:47 +0000
Message-ID: <198818.patch.ec9b92c9f12f@nixpkgs.nixlore.dev>
In-Reply-To: <198818@nixpkgs.nixlore.dev>
References: <198818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198818/commits/ec9b92c9f12f164af6edbd6cdadb1fa6822da637
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 10 +++++-----
 pkgs/top-level/linux-kernels.nix                 |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index b3ed0b165778..d4c31e555f42 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -8,10 +8,10 @@ let
     variant = "lts";
   };
 
-  nextVariant = {
-    version = "6.0.0";
-    hash = "sha256-E7T8eHwMKYShv4KWdCbHQmpn+54edJoKdimZY3GFbPU=";
-    variant = "next";
+  mainVariant = {
+    version = "6.0.6";
+    hash = "sha256-JMfAtiPDgoVF+ypeFXev06PL39ZM2H7m07IxpasjAoM=";
+    variant = "main";
   };
 
   xanmodKernelFor = { version, suffix ? "xanmod1", hash, variant }: buildLinux (args // rec {
@@ -55,5 +55,5 @@ let
 in
 {
   lts = xanmodKernelFor ltsVariant;
-  next = xanmodKernelFor nextVariant;
+  main = xanmodKernelFor mainVariant;
 }
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 1cf7b5b02b99..2a075155e43f 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -233,7 +233,7 @@ in {
 
     linux_xanmod = xanmodKernels.lts;
     linux_xanmod_stable = throw "linux_xanmod_stable was removed because it has reached its end of life upstream";
-    linux_xanmod_latest = xanmodKernels.next;
+    linux_xanmod_latest = xanmodKernels.main;
     linux_xanmod_tt = throw "linux_xanmod_tt was removed because upstream no longer offers this option";
 
     linux_libre = deblobKernel packageAliases.linux_default.kernel;
