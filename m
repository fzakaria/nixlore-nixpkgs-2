From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] pkgsMusl.libusb-compat-0_1: fix eval
Date: Fri, 07 Aug 2020 12:09:45 +0000
Message-ID: <94862.patch.84d0f3fa7dfb@nixpkgs.nixlore.dev>
In-Reply-To: <94862@nixpkgs.nixlore.dev>
References: <94862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94862/commits/84d0f3fa7dfb7909a3bd92adac7b25af728175fa
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e89e2edc7349c0df15fa03b8229c370340547538 did not move all files when moving the directory.

Fixes: https://github.com/NixOS/nixpkgs/issues/96947
---
 .../libraries/libusb-compat/fix-headers.patch          | 10 ++++++++++
 pkgs/development/libraries/libusb/fix-headers.patch    | 10 ----------
 2 files changed, 10 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/libraries/libusb-compat/fix-headers.patch
 delete mode 100644 pkgs/development/libraries/libusb/fix-headers.patch

diff --git a/pkgs/development/libraries/libusb-compat/fix-headers.patch b/pkgs/development/libraries/libusb-compat/fix-headers.patch
new file mode 100644
index 000000000000..ea9cbc34978e
--- /dev/null
+++ b/pkgs/development/libraries/libusb-compat/fix-headers.patch
@@ -0,0 +1,10 @@
+--- libusb-compat-0.1.5.orig/libusb/usb.h
++++ libusb-compat-0.1.5/libusb/usb.h
+@@ -25,6 +25,7 @@
+ #ifndef __USB_H__
+ #define __USB_H__
+ 
++#include <sys/types.h>
+ #include <unistd.h>
+ #include <stdlib.h>
+ #include <limits.h>
diff --git a/pkgs/development/libraries/libusb/fix-headers.patch b/pkgs/development/libraries/libusb/fix-headers.patch
deleted file mode 100644
index ea9cbc34978e..000000000000
--- a/pkgs/development/libraries/libusb/fix-headers.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- libusb-compat-0.1.5.orig/libusb/usb.h
-+++ libusb-compat-0.1.5/libusb/usb.h
-@@ -25,6 +25,7 @@
- #ifndef __USB_H__
- #define __USB_H__
- 
-+#include <sys/types.h>
- #include <unistd.h>
- #include <stdlib.h>
- #include <limits.h>
