From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mail-notification: remove an unused patch
Date: Sun, 15 Jan 2023 02:44:05 +0000
Message-ID: <210810.patch.47841541940c@nixpkgs.nixlore.dev>
In-Reply-To: <210810@nixpkgs.nixlore.dev>
References: <210810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210810/commits/47841541940c826b8facd1759f787ce1c47897e1
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mail-notification is previously a top-level package.

The package is removed in 193c893, so this patch is not needed.
---
 ...ail-notification-dont-link-against-bsd-compat.patch | 10 ----------
 1 file changed, 10 deletions(-)
 delete mode 100644 pkgs/desktops/gnome-2/desktop/mail-notification/patches/mail-notification-dont-link-against-bsd-compat.patch

diff --git a/pkgs/desktops/gnome-2/desktop/mail-notification/patches/mail-notification-dont-link-against-bsd-compat.patch b/pkgs/desktops/gnome-2/desktop/mail-notification/patches/mail-notification-dont-link-against-bsd-compat.patch
deleted file mode 100644
index e246a8cc9389..000000000000
--- a/pkgs/desktops/gnome-2/desktop/mail-notification/patches/mail-notification-dont-link-against-bsd-compat.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- jbsrc/jb.c.orig	2014-01-19 20:06:48.525462981 +0100
-+++ jbsrc/jb.c	2014-01-19 20:07:36.087934897 +0100
-@@ -425,7 +425,6 @@
-        */
-       jb_compile_options_add_cflags(object->compile_options, "-std=c99");
-       jb_compile_options_add_cppflags(object->compile_options, "-D_BSD_SOURCE -D_POSIX_C_SOURCE=199309L");
--      jb_compile_options_add_libs(object->compile_options, "-lbsd-compat");
-     }
- 
-   jb_compile_options_add_string_defines(object->compile_options,
