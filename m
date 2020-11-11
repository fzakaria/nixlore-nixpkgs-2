From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireguard: Fix building on Linux 4.5.76+
Date: Wed, 11 Nov 2020 13:31:18 +0000
Message-ID: <103451.patch.dd756d5d39a2@nixpkgs.nixlore.dev>
In-Reply-To: <103451@nixpkgs.nixlore.dev>
References: <103451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103451/commits/dd756d5d39a21677f6cf7de018bbc970d7f74117
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://lists.zx2c4.com/pipermail/wireguard/2020-November/005977.html
---
 pkgs/os-specific/linux/wireguard/default.nix          |  3 +++
 .../linux/wireguard/wireguard-5.4.76+.patch           | 11 +++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/os-specific/linux/wireguard/wireguard-5.4.76+.patch

diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
index b8b65fecafc2..e2fedaa39f5e 100644
--- a/pkgs/os-specific/linux/wireguard/default.nix
+++ b/pkgs/os-specific/linux/wireguard/default.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation rec {
     sha256 = "1nd2kc3c62907kxm1084dw7krd8xsy3hxydmcpz4jvk03vm5dnkg";
   };
 
+  # Fix building on Linux > 5.4.76
+  patches = [ ./wireguard-5.4.76+.patch ];
+
   hardeningDisable = [ "pic" ];
 
   KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
diff --git a/pkgs/os-specific/linux/wireguard/wireguard-5.4.76+.patch b/pkgs/os-specific/linux/wireguard/wireguard-5.4.76+.patch
new file mode 100644
index 000000000000..c86b45124677
--- /dev/null
+++ b/pkgs/os-specific/linux/wireguard/wireguard-5.4.76+.patch
@@ -0,0 +1,11 @@
+--- a/src/compat/compat-asm.h	2020-11-10 19:11:15.526802518 +0500
++++ b/src/compat/compat-asm.h	2020-11-10 19:11:21.678802669 +0500
+@@ -40,7 +40,7 @@
+ #undef pull
+ #endif
+ 
+-#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 5, 0)
++#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 4, 76)
+ #define SYM_FUNC_START ENTRY
+ #define SYM_FUNC_END ENDPROC
+ #endif
