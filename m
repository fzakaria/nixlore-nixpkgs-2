From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_6_1,linux_6_5: backport patch from 6.6 for NFS fix
Date: Thu, 21 Sep 2023 16:04:22 +0000
Message-ID: <256526.patch.baa83d5c8971@nixpkgs.nixlore.dev>
In-Reply-To: <256526@nixpkgs.nixlore.dev>
References: <256526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256526/commits/baa83d5c89714e5a856b45dbd348531af54c08b4
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/patches.nix | 9 +++++++++
 pkgs/top-level/linux-kernels.nix          | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index ab3b4e56066e..a53d0973429f 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -44,6 +44,15 @@
       patch = ./modinst-arg-list-too-long.patch;
     };
 
+  selinux_empty_opts =
+    { name = "selinux-empty-opts";
+      patch = fetchurl {
+        name = "selinux-empty-opts.patch";
+        url = "https://lore.kernel.org/selinux/20230911142358.883728-1-omosnace@redhat.com/raw";
+        hash = "sha256-FP28/xMfmnDPFO2G9Jpik+t4rVfWEFpdB0Lh1QGLx6E=";
+      };
+    };
+
   cpu-cgroup-v2 = import ./cpu-cgroup-v2-patches;
 
   hardened = let
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 2ba4a61e8b77..c64d388ffe3c 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -165,6 +165,7 @@ in {
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
         kernelPatches.dell_xps_regression
+        kernelPatches.selinux_empty_opts # backport NFS fix from 6.6
       ];
     };
 
@@ -190,6 +191,7 @@ in {
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
         kernelPatches.dell_xps_regression
+        kernelPatches.selinux_empty_opts # backport NFS fix from 6.6
       ];
     };
 
