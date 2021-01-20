From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensmtpd: patches for CVE-2020-35679 and CVE-2020-35680
Date: Wed, 20 Jan 2021 21:00:55 +0000
Message-ID: <110219.patch.e9b8e6e0a983@nixpkgs.nixlore.dev>
In-Reply-To: <110219@nixpkgs.nixlore.dev>
References: <110219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110219/commits/e9b8e6e0a98372639389b9686085384c0a278045
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mail/opensmtpd/CVE-2020-35679.patch       | 41 +++++++++++++++++++
 .../mail/opensmtpd/CVE-2020-35680.patch       | 26 ++++++++++++
 pkgs/servers/mail/opensmtpd/default.nix       |  2 +
 3 files changed, 69 insertions(+)
 create mode 100644 pkgs/servers/mail/opensmtpd/CVE-2020-35679.patch
 create mode 100644 pkgs/servers/mail/opensmtpd/CVE-2020-35680.patch

diff --git a/pkgs/servers/mail/opensmtpd/CVE-2020-35679.patch b/pkgs/servers/mail/opensmtpd/CVE-2020-35679.patch
new file mode 100644
index 000000000000..2a22da8c8ca7
--- /dev/null
+++ b/pkgs/servers/mail/opensmtpd/CVE-2020-35679.patch
@@ -0,0 +1,41 @@
+From 79a034b4aed29e965f45a13409268290c9910043 Mon Sep 17 00:00:00 2001
+From: martijn <martijn@openbsd.org>
+Date: Wed, 23 Dec 2020 08:12:14 +0000
+Subject: [PATCH] Use regfree after we're done with preg.
+
+From gilles@
+---
+ usr.sbin/smtpd/table.c | 9 +++++++--
+ 1 file changed, 7 insertions(+), 2 deletions(-)
+
+diff --git a/smtpd/table.c b/smtpd/table.c
+index b79451caadd..1d82d88b81a 100644
+--- a/smtpd/table.c
++++ b/smtpd/table.c
+@@ -1,4 +1,4 @@
+-/*	$OpenBSD: table.c,v 1.48 2019/01/10 07:40:52 eric Exp $	*/
++/*	$OpenBSD: table.c,v 1.49 2020/12/23 08:12:14 martijn Exp $	*/
+ 
+ /*
+  * Copyright (c) 2013 Eric Faurot <eric@openbsd.org>
+@@ -464,6 +464,7 @@ table_regex_match(const char *string, const char *pattern)
+ {
+ 	regex_t preg;
+ 	int	cflags = REG_EXTENDED|REG_NOSUB;
++	int ret;
+ 
+ 	if (strncmp(pattern, "(?i)", 4) == 0) {
+ 		cflags |= REG_ICASE;
+@@ -473,7 +474,11 @@ table_regex_match(const char *string, const char *pattern)
+ 	if (regcomp(&preg, pattern, cflags) != 0)
+ 		return (0);
+ 
+-	if (regexec(&preg, string, 0, NULL, 0) != 0)
++	ret = regexec(&preg, string, 0, NULL, 0);
++
++	regfree(&preg);
++
++	if (ret != 0)
+ 		return (0);
+ 
+ 	return (1);
diff --git a/pkgs/servers/mail/opensmtpd/CVE-2020-35680.patch b/pkgs/servers/mail/opensmtpd/CVE-2020-35680.patch
new file mode 100644
index 000000000000..fd8b9e8795b0
--- /dev/null
+++ b/pkgs/servers/mail/opensmtpd/CVE-2020-35680.patch
@@ -0,0 +1,26 @@
+From 6c3220444ed06b5796dedfd53a0f4becd903c0d1 Mon Sep 17 00:00:00 2001
+From: millert <millert@openbsd.org>
+Date: Wed, 23 Dec 2020 20:17:49 +0000
+Subject: [PATCH] smtpd's filter state machine can prematurely release
+ resources leading to a crash.  From gilles@
+
+---
+ usr.sbin/smtpd/lka_filter.c | 7 +------
+ 1 file changed, 1 insertion(+), 6 deletions(-)
+
+diff --git a/smtpd/lka_filter.c b/smtpd/lka_filter.c
+index 21b10ce1033..d1194254d8d 100644
+--- a/smtpd/lka_filter.c
++++ b/smtpd/lka_filter.c
+@@ -600,11 +600,6 @@ filter_session_io(struct io *io, int evt, void *arg)
+ 		filter_data(fs->id, line);
+ 
+ 		goto nextline;
+-
+-	case IO_DISCONNECTED:
+-		io_free(fs->io);
+-		fs->io = NULL;
+-		break;
+ 	}
+ }
+ 
diff --git a/pkgs/servers/mail/opensmtpd/default.nix b/pkgs/servers/mail/opensmtpd/default.nix
index c489f2b14f73..43f055334ef3 100644
--- a/pkgs/servers/mail/opensmtpd/default.nix
+++ b/pkgs/servers/mail/opensmtpd/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./proc_path.diff # TODO: upstream to OpenSMTPD, see https://github.com/NixOS/nixpkgs/issues/54045
+    ./CVE-2020-35679.patch
+    ./CVE-2020-35680.patch
   ];
 
   # See https://github.com/OpenSMTPD/OpenSMTPD/issues/885 for the `sh bootstrap`
