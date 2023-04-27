From: =?utf-8?q?Markus_Partheym=C3=BCller?= <markus.partheymueller@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.ax99100: fix build with Linux >= 6.2
Date: Thu, 27 Apr 2023 14:28:49 +0000
Message-ID: <228538.patch.13836ea146c1@nixpkgs.nixlore.dev>
In-Reply-To: <228538@nixpkgs.nixlore.dev>
References: <228538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228538/commits/13836ea146c155809786ea16315efb0db52c8404
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ax99100/default.nix            |  4 +++-
 .../linux/ax99100/kernel-6.2-fix-pointer-type.patch   | 11 +++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/ax99100/kernel-6.2-fix-pointer-type.patch

diff --git a/pkgs/os-specific/linux/ax99100/default.nix b/pkgs/os-specific/linux/ax99100/default.nix
index 600e02de7074..9ff6add9fe9e 100644
--- a/pkgs/os-specific/linux/ax99100/default.nix
+++ b/pkgs/os-specific/linux/ax99100/default.nix
@@ -26,7 +26,9 @@ stdenv.mkDerivation
   patches = [
     ./kernel-5.18-pci_free_consistent-pci_alloc_consistent.patch
     ./kernel-6.1-set_termios-const-ktermios.patch
-  ];
+  ] ++ (lib.optional (lib.versionAtLeast kernel.version "6.2") [
+    ./kernel-6.2-fix-pointer-type.patch
+  ]);
 
   patchFlags = [ "-p0" ];
 
diff --git a/pkgs/os-specific/linux/ax99100/kernel-6.2-fix-pointer-type.patch b/pkgs/os-specific/linux/ax99100/kernel-6.2-fix-pointer-type.patch
new file mode 100644
index 000000000000..39071f2f4798
--- /dev/null
+++ b/pkgs/os-specific/linux/ax99100/kernel-6.2-fix-pointer-type.patch
@@ -0,0 +1,11 @@
+--- ax99100_spi.c
++++ ax99100_spi.c
+@@ -76,7 +76,7 @@ int spi_suspend_count;
+ static unsigned int spi_major = 241;
+ static unsigned int spi_min_count = 0;
+ /* device Class */
+-static char *ax_devnode(struct device *dev, umode_t *mode)
++static char *ax_devnode(const struct device *dev, umode_t *mode)
+ {
+ 	return kasprintf(GFP_KERNEL, "%s", dev_name(dev));
+ }
