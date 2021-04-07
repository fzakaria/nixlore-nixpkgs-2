From: "Ryan Trinkle" <ryan@trinkle.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtualbox: add patch to enable building with linux kernel 5.11
Date: Wed, 07 Apr 2021 16:25:49 +0000
Message-ID: <118740.patch.8aa84bc5794a@nixpkgs.nixlore.dev>
In-Reply-To: <118740@nixpkgs.nixlore.dev>
References: <118740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118740/commits/8aa84bc5794affa169d503c6ac5c3b91a251eb45
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/virtualbox/default.nix      | 12 ++++++++++--
 .../linux/virtualbox/linux-kernel-5.11.patch       | 14 ++++++++++++++
 2 files changed, 24 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/os-specific/linux/virtualbox/linux-kernel-5.11.patch

diff --git a/pkgs/os-specific/linux/virtualbox/default.nix b/pkgs/os-specific/linux/virtualbox/default.nix
index f795d36207a8..6a17dc71f78a 100644
--- a/pkgs/os-specific/linux/virtualbox/default.nix
+++ b/pkgs/os-specific/linux/virtualbox/default.nix
@@ -1,6 +1,8 @@
-{ stdenv, virtualbox, kernel }:
+{ stdenv, virtualbox, kernel, lib }:
 
-stdenv.mkDerivation {
+let inherit (lib) optional versionAtLeast;
+
+in stdenv.mkDerivation {
   name = "virtualbox-modules-${virtualbox.version}-${kernel.version}";
   src = virtualbox.modsrc;
   hardeningDisable = [
@@ -14,6 +16,12 @@ stdenv.mkDerivation {
   makeFlags = [ "INSTALL_MOD_PATH=$(out)" ];
   installTargets = [ "install" ];
 
+  # VirtualBox 6.1.18 doesn't build with linux kernel 5.11.  This fix is based on
+  # the discussion at https://forums.virtualbox.org/viewtopic.php?f=7&t=101860
+  patches = optional (versionAtLeast kernel.version "5.11" && versionAtLeast "6.1.18" virtualbox.version) [
+    ./linux-kernel-5.11.patch
+  ];
+
   enableParallelBuilding = true;
 
   meta = virtualbox.meta // {
diff --git a/pkgs/os-specific/linux/virtualbox/linux-kernel-5.11.patch b/pkgs/os-specific/linux/virtualbox/linux-kernel-5.11.patch
new file mode 100644
index 000000000000..7f7c73ea1e44
--- /dev/null
+++ b/pkgs/os-specific/linux/virtualbox/linux-kernel-5.11.patch
@@ -0,0 +1,14 @@
+diff --git a/src/VBox/HostDrivers/VBoxNetFlt/linux/VBoxNetFlt-linux.c b/src/VBox/HostDrivers/VBoxNetFlt/linux/VBoxNetFlt-linux.c
+index 8819b580a0..bf68eac2e7 100644
+--- a/vboxnetflt/linux/VBoxNetFlt-linux.c
++++ b/vboxnetflt/linux/VBoxNetFlt-linux.c
+@@ -48,6 +48,9 @@
+ #if RTLNX_VER_MIN(4,5,0)
+ #include <uapi/linux/pkt_cls.h>
+ #endif
++#if RTLNX_VER_MIN(5,11,0)
++#include <linux/ethtool.h>
++#endif
+ #include <net/ipv6.h>
+ #include <net/if_inet6.h>
+ #include <net/addrconf.h>
