From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yasr: use patch file extension
Date: Thu, 06 Aug 2020 01:19:28 +0000
Message-ID: <94762.patch.2c9623ee0315@nixpkgs.nixlore.dev>
In-Reply-To: <94762@nixpkgs.nixlore.dev>
References: <94762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94762/commits/2c9623ee0315477220c3cd4570ed37176c681e8d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../yasr/10_fix_openpty_forkpty_declarations  | 25 -------------------
 .../10_fix_openpty_forkpty_declarations.patch | 25 +++++++++++++++++++
 pkgs/applications/audio/yasr/20_maxpathlen    | 11 --------
 .../audio/yasr/20_maxpathlen.patch            | 11 ++++++++
 pkgs/applications/audio/yasr/30_conf          | 18 -------------
 pkgs/applications/audio/yasr/30_conf.patch    | 18 +++++++++++++
 .../audio/yasr/40_dectalk_extended_chars      | 14 -----------
 .../yasr/40_dectalk_extended_chars.patch      | 14 +++++++++++
 pkgs/applications/audio/yasr/default.nix      |  8 +++---
 9 files changed, 72 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/applications/audio/yasr/10_fix_openpty_forkpty_declarations
 create mode 100644 pkgs/applications/audio/yasr/10_fix_openpty_forkpty_declarations.patch
 delete mode 100644 pkgs/applications/audio/yasr/20_maxpathlen
 create mode 100644 pkgs/applications/audio/yasr/20_maxpathlen.patch
 delete mode 100644 pkgs/applications/audio/yasr/30_conf
 create mode 100644 pkgs/applications/audio/yasr/30_conf.patch
 delete mode 100644 pkgs/applications/audio/yasr/40_dectalk_extended_chars
 create mode 100644 pkgs/applications/audio/yasr/40_dectalk_extended_chars.patch

diff --git a/pkgs/applications/audio/yasr/10_fix_openpty_forkpty_declarations b/pkgs/applications/audio/yasr/10_fix_openpty_forkpty_declarations
deleted file mode 100644
index f575af5ecd31..000000000000
--- a/pkgs/applications/audio/yasr/10_fix_openpty_forkpty_declarations
+++ /dev/null
@@ -1,25 +0,0 @@
-Disable openpty() and forkpty() prototypes when needed.
---- a/yasr/yasr.h
-+++ b/yasr/yasr.h
-@@ -308,8 +308,10 @@ extern void opt_set(int num, void *val);
- extern void opt_queue_empty(int ll);
- extern void opt_write(FILE * fp);
- 
-+#ifndef HAVE_OPENPTY
- /* openpty.c prototypes */
- extern int openpty(int *, int *, char *, struct termios *, struct winsize *);
-+#endif
- 
- /* cfmakeraw.c prototypes */
- extern void cfmakeraw(struct termios *);
-@@ -317,8 +319,10 @@ extern void cfmakeraw(struct termios *);
- /* login_tty.c prototypes */
- extern int login_tty(int);
- 
-+#ifndef HAVE_FORKPTY
- /* forkpty.c prototypes */
- extern int forkpty(int *, char *, struct termios *, struct winsize *);
-+#endif
- 
- /* tbc - Would it be more efficient to ensure that "blank" grids always held
-    ascii 0x20 rather than ascii 0x00? */
diff --git a/pkgs/applications/audio/yasr/10_fix_openpty_forkpty_declarations.patch b/pkgs/applications/audio/yasr/10_fix_openpty_forkpty_declarations.patch
new file mode 100644
index 000000000000..f575af5ecd31
--- /dev/null
+++ b/pkgs/applications/audio/yasr/10_fix_openpty_forkpty_declarations.patch
@@ -0,0 +1,25 @@
+Disable openpty() and forkpty() prototypes when needed.
+--- a/yasr/yasr.h
++++ b/yasr/yasr.h
+@@ -308,8 +308,10 @@ extern void opt_set(int num, void *val);
+ extern void opt_queue_empty(int ll);
+ extern void opt_write(FILE * fp);
+ 
++#ifndef HAVE_OPENPTY
+ /* openpty.c prototypes */
+ extern int openpty(int *, int *, char *, struct termios *, struct winsize *);
++#endif
+ 
+ /* cfmakeraw.c prototypes */
+ extern void cfmakeraw(struct termios *);
+@@ -317,8 +319,10 @@ extern void cfmakeraw(struct termios *);
+ /* login_tty.c prototypes */
+ extern int login_tty(int);
+ 
++#ifndef HAVE_FORKPTY
+ /* forkpty.c prototypes */
+ extern int forkpty(int *, char *, struct termios *, struct winsize *);
++#endif
+ 
+ /* tbc - Would it be more efficient to ensure that "blank" grids always held
+    ascii 0x20 rather than ascii 0x00? */
diff --git a/pkgs/applications/audio/yasr/20_maxpathlen b/pkgs/applications/audio/yasr/20_maxpathlen
deleted file mode 100644
index 386c6cbf22bd..000000000000
--- a/pkgs/applications/audio/yasr/20_maxpathlen
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/yasr/config.c.orig	2011-11-28 03:56:58.764995828 +0100
-+++ a/yasr/config.c	2011-11-28 03:57:00.048967703 +0100
-@@ -60,7 +60,7 @@
-   int args, arg[16], *argp;
-   int i, key, ln = 0, mode = 0;
-   char *home, *ptr, *s;
--  char confname[MAXPATHLEN];
-+  char confname[strlen(PACKAGE_DATA_DIR) + 10 + 1];
- 
-   if ((home = getenv("HOME")) != NULL)
-   {
diff --git a/pkgs/applications/audio/yasr/20_maxpathlen.patch b/pkgs/applications/audio/yasr/20_maxpathlen.patch
new file mode 100644
index 000000000000..386c6cbf22bd
--- /dev/null
+++ b/pkgs/applications/audio/yasr/20_maxpathlen.patch
@@ -0,0 +1,11 @@
+--- a/yasr/config.c.orig	2011-11-28 03:56:58.764995828 +0100
++++ a/yasr/config.c	2011-11-28 03:57:00.048967703 +0100
+@@ -60,7 +60,7 @@
+   int args, arg[16], *argp;
+   int i, key, ln = 0, mode = 0;
+   char *home, *ptr, *s;
+-  char confname[MAXPATHLEN];
++  char confname[strlen(PACKAGE_DATA_DIR) + 10 + 1];
+ 
+   if ((home = getenv("HOME")) != NULL)
+   {
diff --git a/pkgs/applications/audio/yasr/30_conf b/pkgs/applications/audio/yasr/30_conf
deleted file mode 100644
index 98e959f55f31..000000000000
--- a/pkgs/applications/audio/yasr/30_conf
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/yasr.conf b/yasr.conf
-index 1e07fc6..72f5922 100644
---- a/yasr.conf
-+++ b/yasr.conf
-@@ -59,11 +59,11 @@ synthesizer=emacspeak server
- #synthesizer=speech dispatcher
- #synthesizer port=S0
- #synthesizer port=l0
--synthesizer port=|/usr/local/bin/eflite
-+synthesizer port=|eflite
- # Below line appropriate for Speech Dispatcher in its default configuration
- #synthesizer port=127.0.0.1:6560
- key echo=off
--shell=/bin/bash
-+shell=/bin/sh
- special=off
- up and down arrows=speak line
- DisableKey=6925
diff --git a/pkgs/applications/audio/yasr/30_conf.patch b/pkgs/applications/audio/yasr/30_conf.patch
new file mode 100644
index 000000000000..98e959f55f31
--- /dev/null
+++ b/pkgs/applications/audio/yasr/30_conf.patch
@@ -0,0 +1,18 @@
+diff --git a/yasr.conf b/yasr.conf
+index 1e07fc6..72f5922 100644
+--- a/yasr.conf
++++ b/yasr.conf
+@@ -59,11 +59,11 @@ synthesizer=emacspeak server
+ #synthesizer=speech dispatcher
+ #synthesizer port=S0
+ #synthesizer port=l0
+-synthesizer port=|/usr/local/bin/eflite
++synthesizer port=|eflite
+ # Below line appropriate for Speech Dispatcher in its default configuration
+ #synthesizer port=127.0.0.1:6560
+ key echo=off
+-shell=/bin/bash
++shell=/bin/sh
+ special=off
+ up and down arrows=speak line
+ DisableKey=6925
diff --git a/pkgs/applications/audio/yasr/40_dectalk_extended_chars b/pkgs/applications/audio/yasr/40_dectalk_extended_chars
deleted file mode 100644
index cc1f0af86065..000000000000
--- a/pkgs/applications/audio/yasr/40_dectalk_extended_chars
+++ /dev/null
@@ -1,14 +0,0 @@
-Index: yasr-0.6.9/yasr/tts.c
-===================================================================
---- yasr-0.6.9.orig/yasr/tts.c	2008-02-03 00:10:07.000000000 +1100
-+++ yasr-0.6.9/yasr/tts.c	2012-02-05 10:59:06.059007839 +1100
-@@ -281,6 +281,9 @@
-   char *p = synth[tts.synth].unspeakable;
- 
-   if (ch < 32) return 1;
-+  /* characters with high bit set cause DECTALK to crash */
-+  if (tts.synth == TTS_DECTALK && ch & 0x80)
-+    return 1;
-   while (*p)
-   {
-     if (*p++ == ch) return 1;
diff --git a/pkgs/applications/audio/yasr/40_dectalk_extended_chars.patch b/pkgs/applications/audio/yasr/40_dectalk_extended_chars.patch
new file mode 100644
index 000000000000..cc1f0af86065
--- /dev/null
+++ b/pkgs/applications/audio/yasr/40_dectalk_extended_chars.patch
@@ -0,0 +1,14 @@
+Index: yasr-0.6.9/yasr/tts.c
+===================================================================
+--- yasr-0.6.9.orig/yasr/tts.c	2008-02-03 00:10:07.000000000 +1100
++++ yasr-0.6.9/yasr/tts.c	2012-02-05 10:59:06.059007839 +1100
+@@ -281,6 +281,9 @@
+   char *p = synth[tts.synth].unspeakable;
+ 
+   if (ch < 32) return 1;
++  /* characters with high bit set cause DECTALK to crash */
++  if (tts.synth == TTS_DECTALK && ch & 0x80)
++    return 1;
+   while (*p)
+   {
+     if (*p++ == ch) return 1;
diff --git a/pkgs/applications/audio/yasr/default.nix b/pkgs/applications/audio/yasr/default.nix
index 68423197f3c8..fed2ee0d8f75 100644
--- a/pkgs/applications/audio/yasr/default.nix
+++ b/pkgs/applications/audio/yasr/default.nix
@@ -11,10 +11,10 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    ./10_fix_openpty_forkpty_declarations
-    ./20_maxpathlen
-    ./30_conf
-    ./40_dectalk_extended_chars
+    ./10_fix_openpty_forkpty_declarations.patch
+    ./20_maxpathlen.patch
+    ./30_conf.patch
+    ./40_dectalk_extended_chars.patch
   ]; # taken from the debian yasr package
 
   meta = {
