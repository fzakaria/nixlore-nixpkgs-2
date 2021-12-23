From: "Jiuyang Liu" <liu@jiuyang.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add unreleased patch for mac.
Date: Thu, 23 Dec 2021 08:58:23 +0000
Message-ID: <151872.patch.f38ec648ec53@nixpkgs.nixlore.dev>
In-Reply-To: <151872@nixpkgs.nixlore.dev>
References: <151872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151872/commits/f38ec648ec5357d69aa5bd78cfe64471d860bfe3
X-GitHub-Login: sequencer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/23.nix              |  1 +
 ...warning-from-unix_rootdir-on-systems.patch | 48 +++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/tools/security/gnupg/silence-warning-from-unix_rootdir-on-systems.patch

diff --git a/pkgs/tools/security/gnupg/23.nix b/pkgs/tools/security/gnupg/23.nix
index f818dc7f11b0..65e566f4cb31 100644
--- a/pkgs/tools/security/gnupg/23.nix
+++ b/pkgs/tools/security/gnupg/23.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
     ./tests-add-test-cases-for-import-without-uid.patch
     ./allow-import-of-previously-known-keys-even-without-UI.patch
     ./accept-subkeys-with-a-good-revocation-but-no-self-sig.patch
+    ./silence-warning-from-unix_rootdir-on-systems.patch
   ];
   postPatch = ''
     sed -i 's,hkps://hkps.pool.sks-keyservers.net,hkps://keys.openpgp.org,g' configure doc/dirmngr.texi doc/gnupg.info-1
diff --git a/pkgs/tools/security/gnupg/silence-warning-from-unix_rootdir-on-systems.patch b/pkgs/tools/security/gnupg/silence-warning-from-unix_rootdir-on-systems.patch
new file mode 100644
index 000000000000..3531c07f9419
--- /dev/null
+++ b/pkgs/tools/security/gnupg/silence-warning-from-unix_rootdir-on-systems.patch
@@ -0,0 +1,48 @@
+From: Werner Koch <wk@gnupg.org>
+Date: Wed, 20 Oct 2021 14:39:23 +0000 (+0200)
+Subject: common: Silence warning from unix_rootdir on systems w/o /proc
+X-Git-Tag: gnupg-2.3.4~52
+X-Git-Url: http://git.gnupg.org/cgi-bin/gitweb.cgi?p=gnupg.git;a=commitdiff_plain;h=4cb44914b57a8db9d2f0d24e11d2b5e6fedc0a87
+
+common: Silence warning from unix_rootdir on systems w/o /proc
+
+* common/homedir.c (unix_rootdir): Silence diagnostic in the common
+case.
+(MYPROC_SELF_EXE): Support NetBSD.
+--
+
+GnuPG-bug-id: 5656
+---
+
+diff --git a/common/homedir.c b/common/homedir.c
+index 455c188c9..2877101e3 100644
+--- a/common/homedir.c
++++ b/common/homedir.c
+@@ -68,7 +68,9 @@
+  * text was read.  */
+ #if __linux__
+ # define MYPROC_SELF_EXE "/proc/self/exe"
+-#else /* Assume *BSD*/
++#elif defined(__NetBSD__)
++# define MYPROC_SELF_EXE "/proc/curproc/exe"
++#else /* Assume other BSDs */
+ # define MYPROC_SELF_EXE "/proc/curproc/file"
+ #endif
+ 
+@@ -495,13 +497,13 @@ unix_rootdir (int want_sysconfdir)
+           if (nread < 0)
+             {
+               err = gpg_error_from_syserror ();
+-              log_info ("error reading symlink '%s': %s\n",
+-                        MYPROC_SELF_EXE, gpg_strerror (err));
+               buffer[0] = 0;
+               if ((name = getenv ("GNUPG_BUILD_ROOT")) && *name == '/')
+                 {
+                   /* Try a fallback for systems w/o a supported /proc
+-                   * file system.  */
++                   * file system if we are running a regression test.  */
++                  log_info ("error reading symlink '%s': %s\n",
++                            MYPROC_SELF_EXE, gpg_strerror (err));
+                   xfree  (buffer);
+                   buffer = xstrconcat (name, "/bin/gpgconf", NULL);
+                   log_info ("trying fallback '%s'\n", buffer);
