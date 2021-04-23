From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: fix lxd support with ubuntu patches
Date: Fri, 23 Apr 2021 02:36:14 +0000
Message-ID: <120288.patch.ff30036cbd01@nixpkgs.nixlore.dev>
In-Reply-To: <120288@nixpkgs.nixlore.dev>
References: <120288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120288/commits/ff30036cbd014a022feb504b8c4c004a03184dc0
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently things are like this:

systemd: if /sys is writeable we can use namespaces
ubuntu: no, not on lxd.
so systemd fails to start things properly based on wrong assumptions.

currently there's no upstream patch for it, so ubuntu has one that makes it work. it makes sense to add it here so we're compatible with lxd.

So that's the patch and some others to fix startup errors in lxd
---
 ...ore-careful-when-handling-namespacin.patch | 34 +++++++++++++++++
 ...P_SYS_MODULE-units-in-containers-too.patch | 38 +++++++++++++++++++
 pkgs/os-specific/linux/systemd/default.nix    |  3 ++
 3 files changed, 75 insertions(+)
 create mode 100644 pkgs/os-specific/linux/systemd/UBUNTU-Revert-namespace-be-more-careful-when-handling-namespacin.patch
 create mode 100644 pkgs/os-specific/linux/systemd/UBUNTU-units-block-CAP_SYS_MODULE-units-in-containers-too.patch

diff --git a/pkgs/os-specific/linux/systemd/UBUNTU-Revert-namespace-be-more-careful-when-handling-namespacin.patch b/pkgs/os-specific/linux/systemd/UBUNTU-Revert-namespace-be-more-careful-when-handling-namespacin.patch
new file mode 100644
index 000000000000..473b9a10b005
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/UBUNTU-Revert-namespace-be-more-careful-when-handling-namespacin.patch
@@ -0,0 +1,34 @@
+From: Balint Reczey <balint.reczey@canonical.com>
+Date: Thu, 12 Dec 2019 12:56:44 +0100
+Subject: Revert "namespace: be more careful when handling namespacing
+ failures gracefully"
+
+This partially reverts commit 1beab8b0d0ff2d7d1436b52d4a0c3d56dc908962.
+
+Until after the lowest LXD version running this packaged systemd contains
+https://github.com/lxc/lxd/commit/a6b780703350faff8328f3d565f6bac7b6dcf59f
+
+The first LXD version fixed is 3.10. Ubuntu 18.04 LTS has LXD 3.0.3 and is
+supported until 2028.
+---
+ src/core/execute.c | 7 +++++++
+ 1 file changed, 7 insertions(+)
+
+diff --git a/src/core/execute.c b/src/core/execute.c
+index 0ec1bd6..823db9c 100644
+--- a/src/core/execute.c
++++ b/src/core/execute.c
+@@ -3234,6 +3234,13 @@ static int apply_mount_namespace(
+ 
+ finalize:
+         bind_mount_free_many(bind_mounts, n_bind_mounts);
++
++        /* If we couldn't set up the namespace this is probably due to a
++         * missing capability. In this case, silently proceeed. */
++        if (IN_SET(r, -EPERM, -EACCES)) {
++                log_unit_debug_errno(u, r, "Failed to set up namespace, assuming containerized execution, ignoring: %m");
++                return 0;
++        }
+         return r;
+ }
+ 
diff --git a/pkgs/os-specific/linux/systemd/UBUNTU-units-block-CAP_SYS_MODULE-units-in-containers-too.patch b/pkgs/os-specific/linux/systemd/UBUNTU-units-block-CAP_SYS_MODULE-units-in-containers-too.patch
new file mode 100644
index 000000000000..32a02a475a3e
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/UBUNTU-units-block-CAP_SYS_MODULE-units-in-containers-too.patch
@@ -0,0 +1,38 @@
+From: Dimitri John Ledkov <xnox@ubuntu.com>
+Date: Thu, 26 Jul 2018 14:22:25 +0100
+Subject: units: block CAP_SYS_MODULE units in containers too
+
+lxd/lxc usually keep the usernamespace capabilities, whilst in practice one
+does not have these in the initial namespace. Thus add additional condition
+!container, such that sys-kernel-config.mount and systemd-modules.load.service
+are not started in the lxd containers. This should make default lxd containers
+start non-degraded.
+---
+ units/sys-kernel-config.mount         | 1 +
+ units/systemd-modules-load.service.in | 1 +
+ 2 files changed, 2 insertions(+)
+
+diff --git a/units/sys-kernel-config.mount b/units/sys-kernel-config.mount
+index b99b4f4..c6dff31 100644
+--- a/units/sys-kernel-config.mount
++++ b/units/sys-kernel-config.mount
+@@ -14,6 +14,7 @@ Documentation=https://www.freedesktop.org/wiki/Software/systemd/APIFileSystems
+ DefaultDependencies=no
+ ConditionPathExists=/sys/kernel/config
+ ConditionCapability=CAP_SYS_RAWIO
++ConditionVirtualization=!container
+ Before=sysinit.target
+ 
+ # These dependencies are used to make certain that the module is fully
+diff --git a/units/systemd-modules-load.service.in b/units/systemd-modules-load.service.in
+index fdb5b3a..920ae5e 100644
+--- a/units/systemd-modules-load.service.in
++++ b/units/systemd-modules-load.service.in
+@@ -14,6 +14,7 @@ DefaultDependencies=no
+ Conflicts=shutdown.target
+ Before=sysinit.target shutdown.target
+ ConditionCapability=CAP_SYS_MODULE
++ConditionVirtualization=!container
+ ConditionDirectoryNotEmpty=|/lib/modules-load.d
+ ConditionDirectoryNotEmpty=|/usr/lib/modules-load.d
+ ConditionDirectoryNotEmpty=|/usr/local/lib/modules-load.d
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index bd7c646c9200..f4cc2a9e428a 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -151,6 +151,9 @@ stdenv.mkDerivation {
     ./0017-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
     ./0018-logind-seat-debus-show-CanMultiSession-again.patch
     ./0019-pkg-config-derive-prefix-from-prefix.patch
+    # those are from the ubuntu devel version's systemd package sources
+    ./UBUNTU-Revert-namespace-be-more-careful-when-handling-namespacin.patch
+    ./UBUNTU-units-block-CAP_SYS_MODULE-units-in-containers-too.patch
   ];
 
   postPatch = ''
