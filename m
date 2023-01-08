From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: allow use ld-nix.so.conf
Date: Sun, 08 Jan 2023 21:03:26 +0000
Message-ID: <209753.patch.e8d96848e003@nixpkgs.nixlore.dev>
In-Reply-To: <209753@nixpkgs.nixlore.dev>
References: <209753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209753/commits/e8d96848e003deff67ab7d08bda34c8c6fc2ab45
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/common.nix   |  3 +
 .../glibc/dont-use-system-ld-so-cache.patch   | 29 +++-------
 .../glibc/dont-use-system-ld-so-conf.patch    | 57 +++++++++++++++++++
 .../glibc/dont-use-system-ld-so-preload.patch |  9 +--
 4 files changed, 73 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/development/libraries/glibc/dont-use-system-ld-so-conf.patch

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 780a3e091daf..228ac8078d8a 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -74,6 +74,9 @@ stdenv.mkDerivation ({
       /* Don't use /etc/ld.so.cache, for non-NixOS systems.  */
       ./dont-use-system-ld-so-cache.patch
 
+      /* Don't use /etc/ld.so.conf, for non-NixOS systems.  */
+      ./dont-use-system-ld-so-conf.patch
+
       /* Don't use /etc/ld.so.preload, but /etc/ld-nix.so.preload.  */
       ./dont-use-system-ld-so-preload.patch
 
diff --git a/pkgs/development/libraries/glibc/dont-use-system-ld-so-cache.patch b/pkgs/development/libraries/glibc/dont-use-system-ld-so-cache.patch
index 0e0315aca270..0f852f6e6320 100644
--- a/pkgs/development/libraries/glibc/dont-use-system-ld-so-cache.patch
+++ b/pkgs/development/libraries/glibc/dont-use-system-ld-so-cache.patch
@@ -1,8 +1,8 @@
 diff --git a/elf/Makefile b/elf/Makefile
-index 5d666b1b..a5017e9c 100644
+index 5bdf0a38..bf3cb9a7 100644
 --- a/elf/Makefile
 +++ b/elf/Makefile
-@@ -669,14 +669,14 @@ $(objpfx)sln: $(sln-modules:%=$(objpfx)%.o)
+@@ -1317,14 +1317,14 @@ $(objpfx)sln: $(sln-modules:%=$(objpfx)%.o)
  
  $(objpfx)ldconfig: $(ldconfig-modules:%=$(objpfx)%.o)
  
@@ -21,10 +21,10 @@ index 5d666b1b..a5017e9c 100644
 +CFLAGS-rtld.c += $(PREFIX-FLAGS)
 +CFLAGS-dl-usage.c += $(PREFIX-FLAGS) \
    -D'RTLD="$(rtlddir)/$(rtld-installed-name)"'
- 
- cpp-srcs-left := $(all-rtld-routines:=.os)
+ CFLAGS-dl-diagnostics.c += $(SYSCONF-FLAGS) \
+   -D'PREFIX="$(prefix)"' \
 diff --git a/elf/dl-diagnostics.c b/elf/dl-diagnostics.c
-index bef224b3..8e166b12 100644
+index d29bdd69..c7124a65 100644
 --- a/elf/dl-diagnostics.c
 +++ b/elf/dl-diagnostics.c
 @@ -205,7 +205,7 @@ print_paths (void)
@@ -33,24 +33,11 @@ index bef224b3..8e166b12 100644
    _dl_diagnostics_print_labeled_string ("path.rtld", RTLD);
 -  _dl_diagnostics_print_labeled_string ("path.sysconfdir", SYSCONFDIR);
 +  _dl_diagnostics_print_labeled_string ("path.sysconfdir", PREFIX "/etc");
-
+ 
    unsigned int index = 0;
    static const char *system_dirs = SYSTEM_DIRS "\0";
-diff --git a/elf/ldconfig.c b/elf/ldconfig.c
-index 28ed637a..6f07b79a 100644
---- a/elf/ldconfig.c
-+++ b/elf/ldconfig.c
-@@ -57,7 +57,7 @@
- #define TLS_HWCAP_BIT 63
- 
- #ifndef LD_SO_CONF
--# define LD_SO_CONF SYSCONFDIR "/ld.so.conf"
-+# define LD_SO_CONF PREFIX "/etc/ld.so.conf"
- #endif
- 
- /* Get libc version number.  */
 diff --git a/sysdeps/generic/dl-cache.h b/sysdeps/generic/dl-cache.h
-index 964d50a4..2224d651 100644
+index df385dca..b907c214 100644
 --- a/sysdeps/generic/dl-cache.h
 +++ b/sysdeps/generic/dl-cache.h
 @@ -35,7 +35,7 @@
@@ -58,7 +45,7 @@ index 964d50a4..2224d651 100644
  
  #ifndef LD_SO_CACHE
 -# define LD_SO_CACHE SYSCONFDIR "/ld.so.cache"
-+# define LD_SO_CACHE PREFIX "/etc/ld.so.cache"
++# define LD_SO_CACHE "/etc/ld-nix.so.cache"
  #endif
  
  #ifndef add_system_dir
diff --git a/pkgs/development/libraries/glibc/dont-use-system-ld-so-conf.patch b/pkgs/development/libraries/glibc/dont-use-system-ld-so-conf.patch
new file mode 100644
index 000000000000..264f0fa9b7a0
--- /dev/null
+++ b/pkgs/development/libraries/glibc/dont-use-system-ld-so-conf.patch
@@ -0,0 +1,57 @@
+diff --git a/elf/ldconfig.c b/elf/ldconfig.c
+index 57bb95eb..1f4f663c 100644
+--- a/elf/ldconfig.c
++++ b/elf/ldconfig.c
+@@ -57,7 +57,7 @@
+ #define TLS_HWCAP_BIT 63
+ 
+ #ifndef LD_SO_CONF
+-# define LD_SO_CONF SYSCONFDIR "/ld.so.conf"
++# define LD_SO_CONF "/ld-nix.so.conf"
+ #endif
+ 
+ /* Get libc version number.  */
+diff --git a/elf/tst-glibc-hwcaps-prepend-cache.c b/elf/tst-glibc-hwcaps-prepend-cache.c
+index d70d27bb..e797361b 100644
+--- a/elf/tst-glibc-hwcaps-prepend-cache.c
++++ b/elf/tst-glibc-hwcaps-prepend-cache.c
+@@ -46,7 +46,7 @@ do_test (void)
+ 
+   /* Install the default implementation of libmarkermod1.so.  */
+   xmkdirp ("/etc", 0777);
+-  support_write_file_string ("/etc/ld.so.conf", "/glibc-test/lib\n");
++  support_write_file_string ("/etc/ld-nix.so.conf", "/glibc-test/lib\n");
+   xmkdirp ("/glibc-test/lib/glibc-hwcaps/prepend2", 0777);
+   xmkdirp ("/glibc-test/lib/glibc-hwcaps/prepend3", 0777);
+   {
+diff --git a/elf/tst-ldconfig-ld_so_conf-update.c b/elf/tst-ldconfig-ld_so_conf-update.c
+index 76064589..f627a118 100644
+--- a/elf/tst-ldconfig-ld_so_conf-update.c
++++ b/elf/tst-ldconfig-ld_so_conf-update.c
+@@ -33,7 +33,7 @@
+ 
+ #define DSO "libldconfig-ld-mod.so"
+ #define DSO_DIR "/tmp/tst-ldconfig"
+-#define CONF "/etc/ld.so.conf"
++#define CONF "/etc/ld-nix.so.conf"
+ 
+ 
+ static void
+@@ -84,7 +84,7 @@ do_test (void)
+ 
+   FILE *fp = xfopen (CONF, "a+");
+   if (!fp)
+-    FAIL_EXIT1 ("creating /etc/ld.so.conf failed: %m");
++    FAIL_EXIT1 ("creating /etc/ld-nix.so.conf failed: %m");
+   xfclose (fp);
+ 
+   /* Run ldconfig.  */
+@@ -97,7 +97,7 @@ do_test (void)
+   /* Add tst-ldconfig directory to /etc/ld.so.conf.  */
+   fp = xfopen (CONF, "w");
+   if (!(fwrite (DSO_DIR, 1, sizeof (DSO_DIR), fp)))
+-    FAIL_EXIT1 ("updating /etc/ld.so.conf failed: %m");
++    FAIL_EXIT1 ("updating /etc/ld-nix.so.conf failed: %m");
+   xfclose (fp);
+ 
+   /* Try to dlopen the same DSO again, we expect this to still fail.  */
diff --git a/pkgs/development/libraries/glibc/dont-use-system-ld-so-preload.patch b/pkgs/development/libraries/glibc/dont-use-system-ld-so-preload.patch
index 894e2a11cf87..42f91cbf65d1 100644
--- a/pkgs/development/libraries/glibc/dont-use-system-ld-so-preload.patch
+++ b/pkgs/development/libraries/glibc/dont-use-system-ld-so-preload.patch
@@ -1,7 +1,8 @@
-diff -ru glibc-2.20-orig/elf/rtld.c glibc-2.20/elf/rtld.c
---- glibc-2.20-orig/elf/rtld.c	2014-09-07 10:09:09.000000000 +0200
-+++ glibc-2.20/elf/rtld.c	2014-10-27 11:32:25.203043157 +0100
-@@ -1513,7 +1513,7 @@
+diff --git a/elf/rtld.c b/elf/rtld.c
+index 8dafaf61..d52bc63e 100644
+--- a/elf/rtld.c
++++ b/elf/rtld.c
+@@ -1862,7 +1862,7 @@ dl_main (const ElfW(Phdr) *phdr,
       open().  So we do this first.  If it succeeds we do almost twice
       the work but this does not matter, since it is not for production
       use.  */
