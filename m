From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_testing.prl-tools: fix build
Date: Wed, 16 Aug 2023 16:30:59 +0000
Message-ID: <249569.patch.d2d6dfc27d31@nixpkgs.nixlore.dev>
In-Reply-To: <249569@nixpkgs.nixlore.dev>
References: <249569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249569/commits/d2d6dfc27d31c0a24cd9be839182ab293c34bc8f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/prl-tools/default.nix  |  4 +++
 .../linux/prl-tools/linux-6.5.patch           | 31 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/os-specific/linux/prl-tools/linux-6.5.patch

diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
index 7e5fca7a354b..b5381e35615e 100644
--- a/pkgs/os-specific/linux/prl-tools/default.nix
+++ b/pkgs/os-specific/linux/prl-tools/default.nix
@@ -45,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-mPETZiCI/i6xJ3+ououDKaVwrAxK5cr6L6A16oEgIqk=";
   };
 
+  patches = [
+    ./linux-6.5.patch
+  ];
+
   hardeningDisable = [ "pic" "format" ];
 
   nativeBuildInputs = [
diff --git a/pkgs/os-specific/linux/prl-tools/linux-6.5.patch b/pkgs/os-specific/linux/prl-tools/linux-6.5.patch
new file mode 100644
index 000000000000..84e892876496
--- /dev/null
+++ b/pkgs/os-specific/linux/prl-tools/linux-6.5.patch
@@ -0,0 +1,31 @@
+diff --git a/kmods/prl_fs/SharedFolders/Guest/Linux/prl_fs/file.c b/kmods/prl_fs/SharedFolders/Guest/Linux/prl_fs/file.c
+index a81cb07..f807d18 100644
+--- a/kmods/prl_fs/SharedFolders/Guest/Linux/prl_fs/file.c
++++ b/kmods/prl_fs/SharedFolders/Guest/Linux/prl_fs/file.c
+@@ -393,7 +393,9 @@ struct file_operations prlfs_file_fops = {
+ 
+ struct file_operations prlfs_dir_fops = {
+ 	.open		= prlfs_open,
+-#if LINUX_VERSION_CODE >= KERNEL_VERSION(3,11,0)
++#if LINUX_VERSION_CODE >= KERNEL_VERSION(6,5,0)
++	.iterate_shared	= prlfs_readdir,
++#elif LINUX_VERSION_CODE >= KERNEL_VERSION(3,11,0)
+ 	.iterate	= prlfs_readdir,
+ #else
+ 	.readdir	= prlfs_readdir,
+diff --git a/kmods/prl_tg/Toolgate/Guest/Linux/prl_tg/prltg_compat.h b/kmods/prl_tg/Toolgate/Guest/Linux/prl_tg/prltg_compat.h
+index 8a9c0ee..380567e 100644
+--- a/kmods/prl_tg/Toolgate/Guest/Linux/prl_tg/prltg_compat.h
++++ b/kmods/prl_tg/Toolgate/Guest/Linux/prl_tg/prltg_compat.h
+@@ -58,7 +58,10 @@
+ #define OPENSUSE_4_4_76
+ #endif
+ 
+-#if LINUX_VERSION_CODE >= KERNEL_VERSION(4, 9, 0) || defined(OPENSUSE_4_4_76)
++#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 5, 0)
++#define prl_get_user_pages(_1, _2, _3, _4, _5) \
++		get_user_pages(_1, _2, (_3) ? FOLL_WRITE : 0, _4)
++#elif LINUX_VERSION_CODE >= KERNEL_VERSION(4, 9, 0) || defined(OPENSUSE_4_4_76)
+ #define prl_get_user_pages(_1, _2, _3, _4, _5) \
+ 		get_user_pages(_1, _2, (_3) ? FOLL_WRITE : 0, _4, _5)
+ #elif LINUX_VERSION_CODE >= KERNEL_VERSION(4, 6, 0)
