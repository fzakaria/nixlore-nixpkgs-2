From: "Sebastien Waegeneire" <sebastien@waegeneire.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] broadcom: fix build 5.9
Date: Sat, 12 Dec 2020 16:40:07 +0000
Message-ID: <106760.patch.c8dc527c8fad@nixpkgs.nixlore.dev>
In-Reply-To: <106760@nixpkgs.nixlore.dev>
References: <106760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106760/commits/c8dc527c8fad2ea66020c67c549203e61c4f9067
X-GitHub-Login: SebastienWae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch to fix the build error for the 5.9 Linux kernel.
---
 .../linux/broadcom-sta/default.nix            |  2 ++
 .../linux/broadcom-sta/linux-5.9.patch        | 19 +++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/os-specific/linux/broadcom-sta/linux-5.9.patch

diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
index ecaa3896044d..0e8ba0e1a6b2 100644
--- a/pkgs/os-specific/linux/broadcom-sta/default.nix
+++ b/pkgs/os-specific/linux/broadcom-sta/default.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation {
     ./linux-5.1.patch
     # source: https://salsa.debian.org/Herrie82-guest/broadcom-sta/-/commit/247307926e5540ad574a17c062c8da76990d056f
     ./linux-5.6.patch
+    # source: https://bugs.archlinux.org/task/68030
+    ./linux-5.9.patch
     ./null-pointer-fix.patch
     ./gcc.patch
   ];
diff --git a/pkgs/os-specific/linux/broadcom-sta/linux-5.9.patch b/pkgs/os-specific/linux/broadcom-sta/linux-5.9.patch
new file mode 100644
index 000000000000..bcf96ffba1ea
--- /dev/null
+++ b/pkgs/os-specific/linux/broadcom-sta/linux-5.9.patch
@@ -0,0 +1,19 @@
+diff --git a/src/wl/sys/wl_linux.c b/src/wl/sys/wl_linux.c
+index 0d05100..7a972b9 100644
+--- a/src/wl/sys/wl_linux.c
++++ b/src/wl/sys/wl_linux.c
+@@ -1643,8 +1643,13 @@ wl_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd)
+ 		goto done2;
+ 	}
+ 
++#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 9, 0)
++if (uaccess_kernel())
++  buf = ioc.buf;
++#else
+ 	if (segment_eq(get_fs(), KERNEL_DS))
+ 		buf = ioc.buf;
++#endif
+ 
+ 	else if (ioc.buf) {
+ 		if (!(buf = (void *) MALLOC(wl->osh, MAX(ioc.len, WLC_IOCTL_MAXLEN)))) {
+
