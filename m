From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xorg.xdm: drop outdated patch
Date: Sun, 02 Jul 2023 02:25:09 +0000
Message-ID: <241012.patch.ac70395304a1@nixpkgs.nixlore.dev>
In-Reply-To: <241012@nixpkgs.nixlore.dev>
References: <241012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241012/commits/ac70395304a1631e6260af12372260e9d7ba9dbd
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/overrides.nix           |  1 -
 .../x11/xorg/xdm-fix-header-inclusion.patch   | 29 -------------------
 2 files changed, 30 deletions(-)
 delete mode 100644 pkgs/servers/x11/xorg/xdm-fix-header-inclusion.patch

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 9d63228220e7..ecf4508e5829 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -164,7 +164,6 @@ self: super:
   });
 
   xdm = super.xdm.overrideAttrs (attrs: {
-    patches = (attrs.patches or []) ++ [ ./xdm-fix-header-inclusion.patch ];
     buildInputs = attrs.buildInputs ++ [ libxcrypt ];
     configureFlags = attrs.configureFlags or [] ++ [
       "ac_cv_path_RAWCPP=${stdenv.cc.targetPrefix}cpp"
diff --git a/pkgs/servers/x11/xorg/xdm-fix-header-inclusion.patch b/pkgs/servers/x11/xorg/xdm-fix-header-inclusion.patch
deleted file mode 100644
index 7bde988aefd1..000000000000
--- a/pkgs/servers/x11/xorg/xdm-fix-header-inclusion.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-On glibc-2.36 this fails with
-
-    genauth.c:45:12: fatal error: bsd/stdlib.h: No such file or directory
-       45 | #  include <bsd/stdlib.h>
-          |            ^~~~~~~~~~~~~~
-
-This is because the file will be included if HAVE_ARC4RANDOM is true and `__linux__` is set.
-However, this is wrong: arc4random is now defined in glibc-2.36 and thus stdlib.h must be included
-even though HAVE_ARC4RANDOM is true.
-
-diff --git a/xdm/genauth.c b/xdm/genauth.c
-index cd2ad61..74d0ae1 100644
---- a/xdm/genauth.c
-+++ b/xdm/genauth.c
-@@ -40,13 +40,7 @@ from The Open Group.
- 
- #include <errno.h>
- 
--#ifdef HAVE_ARC4RANDOM
--# ifdef __linux__
--#  include <bsd/stdlib.h>
--# else
--#  include <stdlib.h>
--# endif
--#endif
-+#include <stdlib.h>
- 
- #include <time.h>
- #define Time_t time_t
