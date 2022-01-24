From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlp: 1.4.0 -> 1.5.0
Date: Mon, 24 Jan 2022 02:34:54 +0000
Message-ID: <156418.patch.282788713f3c@nixpkgs.nixlore.dev>
In-Reply-To: <156418@nixpkgs.nixlore.dev>
References: <156418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156418/commits/282788713f3c3d13d52290f6db18ab312fc889bd
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tlp/default.nix               |   9 +-
 .../0002-reintroduce-tlp-sleep-service.patch  |  87 +++++++++++++++
 .../0002-tlp-sleep.service-reintroduce.patch  | 104 ------------------
 3 files changed, 91 insertions(+), 109 deletions(-)
 create mode 100644 pkgs/tools/misc/tlp/patches/0002-reintroduce-tlp-sleep-service.patch
 delete mode 100644 pkgs/tools/misc/tlp/patches/0002-tlp-sleep.service-reintroduce.patch

diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
index 84c927260c06..151b8292a596 100644
--- a/pkgs/tools/misc/tlp/default.nix
+++ b/pkgs/tools/misc/tlp/default.nix
@@ -24,19 +24,19 @@
 , networkmanager
 }: stdenv.mkDerivation rec {
   pname = "tlp";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "linrunner";
     repo = "TLP";
     rev = version;
-    sha256 = "sha256-Blwj4cqrrYXohnGyJYe+1NYifxqfS4DoVUHmxFf62i4=";
+    sha256 = "sha256-hHel3BVMzTYfE59kxxADnm8tqtUFntqS3RzmJSZlWjM=";
   };
 
   # XXX: See patch files for relevant explanations.
   patches = [
     ./patches/0001-makefile-correctly-sed-paths.patch
-    ./patches/0002-tlp-sleep.service-reintroduce.patch
+    ./patches/0002-reintroduce-tlp-sleep-service.patch
   ];
 
   buildInputs = [ perl ];
@@ -50,12 +50,11 @@
   # [1]: https://github.com/NixOS/nixpkgs/issues/65718
   # [2]: https://github.com/linrunner/TLP/blob/ab788abf4936dfb44fbb408afc34af834230a64d/Makefile#L4-L46
   makeFlags = [
-    "DESTDIR=${placeholder "out"}"
-
     "TLP_NO_INIT=1"
     "TLP_WITH_ELOGIND=0"
     "TLP_WITH_SYSTEMD=1"
 
+    "DESTDIR=${placeholder "out"}"
     "TLP_BATD=/share/tlp/bat.d"
     "TLP_BIN=/bin"
     "TLP_CONFDEF=/share/tlp/defaults.conf"
diff --git a/pkgs/tools/misc/tlp/patches/0002-reintroduce-tlp-sleep-service.patch b/pkgs/tools/misc/tlp/patches/0002-reintroduce-tlp-sleep-service.patch
new file mode 100644
index 000000000000..08bbafc4b9da
--- /dev/null
+++ b/pkgs/tools/misc/tlp/patches/0002-reintroduce-tlp-sleep-service.patch
@@ -0,0 +1,87 @@
+From a3506c9bc8929645b7b08859e47039b8cc830d22 Mon Sep 17 00:00:00 2001
+From: Bernardo Meurer <bernardo@meurer.org>
+Date: Fri, 15 Oct 2021 23:07:40 -0700
+Subject: [PATCH 2/2] tlp-sleep.service: reintroduce
+
+This patch reintroduces tlp-sleep as a systemd unit as opposed to a
+systemd system-sleep hook script. This is due to the recommendation by
+systemd itself to not use the hook scripts. As per the manual:
+
+> Note that scripts or binaries dropped in /usr/lib/systemd/system-sleep/
+> are intended for local use only and should be considered hacks. If
+> applications want to react to system suspend/hibernation and resume,
+> they should rather use the Inhibitor interface[1].
+---
+ Makefile             |  6 +++---
+ tlp-sleep            | 11 -----------
+ tlp-sleep.service.in | 19 +++++++++++++++++++
+ 3 files changed, 22 insertions(+), 14 deletions(-)
+ delete mode 100644 tlp-sleep
+ create mode 100644 tlp-sleep.service.in
+
+diff --git a/Makefile b/Makefile
+index ab05720..075b42f 100644
+--- a/Makefile
++++ b/Makefile
+@@ -76,6 +76,7 @@ INFILES = \
+ 	tlp.rules \
+ 	tlp-readconfs \
+ 	tlp-run-on \
++	tlp-sleep.service \
+ 	tlp.service \
+ 	tlp-stat \
+ 	tlp.upstart \
+@@ -106,7 +107,6 @@ SHFILES = \
+ 	tlp-rdw-udev.in \
+ 	tlp-rf.in \
+ 	tlp-run-on.in \
+-	tlp-sleep \
+ 	tlp-sleep.elogind \
+ 	tlp-stat.in \
+ 	tlp-usb-udev.in
+@@ -159,7 +159,7 @@ ifneq ($(TLP_NO_INIT),1)
+ endif
+ ifneq ($(TLP_WITH_SYSTEMD),0)
+ 	install -D -m 644 tlp.service $(_SYSD)/tlp.service
+-	install -D -m 755 tlp-sleep $(_SDSL)/tlp
++	install -D -m 644 tlp-sleep.service $(_SYSD)/tlp-sleep.service
+ endif
+ ifneq ($(TLP_WITH_ELOGIND),0)
+ 	install -D -m 755 tlp-sleep.elogind $(_ELOD)/49-tlp-sleep
+@@ -216,7 +216,7 @@ uninstall-tlp:
+ 	rm $(_ULIB)/rules.d/85-tlp.rules
+ 	rm -f $(_SYSV)/tlp
+ 	rm -f $(_SYSD)/tlp.service
+-	rm -f $(_SDSL)/tlp-sleep
++	rm -f $(_SYSD)/tlp-sleep.service
+ 	rm -f $(_ELOD)/49-tlp-sleep
+ 	rm -f $(_SHCPL)/tlp-stat
+ 	rm -f $(_SHCPL)/bluetooth
+diff --git a/tlp-sleep.service.in b/tlp-sleep.service.in
+new file mode 100644
+index 0000000..79c202c
+--- /dev/null
++++ b/tlp-sleep.service.in
+@@ -0,0 +1,19 @@
++# tlp - systemd suspend/resume service
++#
++# Copyright (c) 2021 Thomas Koch <linrunner at gmx.net> and others.
++# This software is licensed under the GPL v2 or later.
++
++[Unit]
++Description=TLP suspend/resume
++Before=sleep.target
++StopWhenUnneeded=yes
++Documentation=https://linrunner.de/tlp
++
++[Service]
++Type=oneshot
++RemainAfterExit=yes
++ExecStart=@TLP_SBIN@/tlp suspend
++ExecStop=@TLP_SBIN@/tlp resume
++
++[Install]
++WantedBy=sleep.target
+-- 
+2.33.0
+
diff --git a/pkgs/tools/misc/tlp/patches/0002-tlp-sleep.service-reintroduce.patch b/pkgs/tools/misc/tlp/patches/0002-tlp-sleep.service-reintroduce.patch
deleted file mode 100644
index 40d89e207dc4..000000000000
--- a/pkgs/tools/misc/tlp/patches/0002-tlp-sleep.service-reintroduce.patch
+++ /dev/null
@@ -1,104 +0,0 @@
-From a3506c9bc8929645b7b08859e47039b8cc830d22 Mon Sep 17 00:00:00 2001
-From: Bernardo Meurer <bernardo@meurer.org>
-Date: Fri, 15 Oct 2021 23:07:40 -0700
-Subject: [PATCH 2/2] tlp-sleep.service: reintroduce
-
-This patch reintroduces tlp-sleep as a systemd unit as opposed to a
-systemd system-sleep hook script. This is due to the recommendation by
-systemd itself to not use the hook scripts. As per the manual:
-
-> Note that scripts or binaries dropped in /usr/lib/systemd/system-sleep/
-> are intended for local use only and should be considered hacks. If
-> applications want to react to system suspend/hibernation and resume,
-> they should rather use the Inhibitor interface[1].
----
- Makefile             |  6 +++---
- tlp-sleep            | 11 -----------
- tlp-sleep.service.in | 19 +++++++++++++++++++
- 3 files changed, 22 insertions(+), 14 deletions(-)
- delete mode 100644 tlp-sleep
- create mode 100644 tlp-sleep.service.in
-
-diff --git a/Makefile b/Makefile
-index ab05720..075b42f 100644
---- a/Makefile
-+++ b/Makefile
-@@ -76,6 +76,7 @@ INFILES = \
- 	tlp.rules \
- 	tlp-readconfs \
- 	tlp-run-on \
-+	tlp-sleep.service \
- 	tlp.service \
- 	tlp-stat \
- 	tlp.upstart \
-@@ -106,7 +107,6 @@ SHFILES = \
- 	tlp-rdw-udev.in \
- 	tlp-rf.in \
- 	tlp-run-on.in \
--	tlp-sleep \
- 	tlp-sleep.elogind \
- 	tlp-stat.in \
- 	tlp-usb-udev.in
-@@ -159,7 +159,7 @@ ifneq ($(TLP_NO_INIT),1)
- endif
- ifneq ($(TLP_WITH_SYSTEMD),0)
- 	install -D -m 644 tlp.service $(_SYSD)/tlp.service
--	install -D -m 755 tlp-sleep $(_SDSL)/tlp
-+	install -D -m 644 tlp-sleep.service $(_SYSD)/tlp-sleep.service
- endif
- ifneq ($(TLP_WITH_ELOGIND),0)
- 	install -D -m 755 tlp-sleep.elogind $(_ELOD)/49-tlp-sleep
-@@ -216,7 +216,7 @@ uninstall-tlp:
- 	rm $(_ULIB)/rules.d/85-tlp.rules
- 	rm -f $(_SYSV)/tlp
- 	rm -f $(_SYSD)/tlp.service
--	rm -f $(_SDSL)/tlp-sleep
-+	rm -f $(_SYSD)/tlp-sleep.service
- 	rm -f $(_ELOD)/49-tlp-sleep
- 	rm -f $(_SHCPL)/tlp-stat
- 	rm -f $(_SHCPL)/bluetooth
-diff --git a/tlp-sleep b/tlp-sleep
-deleted file mode 100644
-index e548d55..0000000
---- a/tlp-sleep
-+++ /dev/null
-@@ -1,11 +0,0 @@
--#!/bin/sh
--
--# tlp - systemd suspend/resume hook
--#
--# Copyright (c) 2021 Thomas Koch <linrunner at gmx.net> and others.
--# This software is licensed under the GPL v2 or later.
--
--case $1 in
--    pre)  tlp suspend ;;
--    post) tlp resume  ;;
--esac
-diff --git a/tlp-sleep.service.in b/tlp-sleep.service.in
-new file mode 100644
-index 0000000..79c202c
---- /dev/null
-+++ b/tlp-sleep.service.in
-@@ -0,0 +1,19 @@
-+# tlp - systemd suspend/resume service
-+#
-+# Copyright (c) 2021 Thomas Koch <linrunner at gmx.net> and others.
-+# This software is licensed under the GPL v2 or later.
-+
-+[Unit]
-+Description=TLP suspend/resume
-+Before=sleep.target
-+StopWhenUnneeded=yes
-+Documentation=https://linrunner.de/tlp
-+
-+[Service]
-+Type=oneshot
-+RemainAfterExit=yes
-+ExecStart=@TLP_SBIN@/tlp suspend
-+ExecStop=@TLP_SBIN@/tlp resume
-+
-+[Install]
-+WantedBy=sleep.target
--- 
-2.33.0
-
