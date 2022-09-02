From: "Stephane Schitter" <stephane@frozenkiwi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] procmail: 3.22 -> 3.24
Date: Fri, 02 Sep 2022 23:00:13 +0000
Message-ID: <189522.patch.cbf720c53c16@nixpkgs.nixlore.dev>
In-Reply-To: <189522@nixpkgs.nixlore.dev>
References: <189522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189522/commits/cbf720c53c16778d4716fb5616b73dc73b6d2ff6
X-GitHub-Login: haskelious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BuGlessRB/procmail/releases/tag/v3.24
---
 .../misc/procmail/CVE-2014-3618.patch         | 18 -------------
 .../procmail/autoconf-bin-lookup-path.patch   | 13 ++++++++++
 pkgs/applications/misc/procmail/default.nix   | 26 +++++++++----------
 3 files changed, 25 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/applications/misc/procmail/CVE-2014-3618.patch
 create mode 100644 pkgs/applications/misc/procmail/autoconf-bin-lookup-path.patch

diff --git a/pkgs/applications/misc/procmail/CVE-2014-3618.patch b/pkgs/applications/misc/procmail/CVE-2014-3618.patch
deleted file mode 100644
index e3aa5600e40e..000000000000
--- a/pkgs/applications/misc/procmail/CVE-2014-3618.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-From http://seclists.org/oss-sec/2014/q3/495 (with whitespace corrected).
-
---- a/src/formisc.c 2013-08-04 00:13:33.000000000 -0700
-+++ b/src/formisc.c 2014-09-03 11:42:25.986002396 -0700
-@@ -84,12 +84,11 @@
- 	case '"':*target++=delim='"';start++;
-       }
-      ;{ int i;
--	do
-+	while(*start)
- 	   if((i= *target++= *start++)==delim)	 /* corresponding delimiter? */
- 	      break;
- 	   else if(i=='\\'&&*start)		    /* skip quoted character */
- 	      *target++= *start++;
--	while(*start);						/* anything? */
-       }
-      hitspc=2;
-    }
diff --git a/pkgs/applications/misc/procmail/autoconf-bin-lookup-path.patch b/pkgs/applications/misc/procmail/autoconf-bin-lookup-path.patch
new file mode 100644
index 000000000000..8dbb5815bbe4
--- /dev/null
+++ b/pkgs/applications/misc/procmail/autoconf-bin-lookup-path.patch
@@ -0,0 +1,13 @@
+--- a/src/autoconf	1970-01-01 01:00:01.000000000 +0100
++++ b/src/autoconf	2022-09-02 22:32:07.501456346 +0200
+@@ -1430,8 +1430,8 @@
+ echo '#endif' >>$ACONF
+
+ cat >lookfor <<HERE
+-for a in /usr/sbin /usr/lib /lib /usr/etc /etc /usr/bin /bin /usr/local/bin \
+- /usr/lbin /usr/local/lib /usr/local /usr/.lib /local/bin /sbin
++IFS=:
++for a in \$PATH
+ do
+  if test -f "\$a/\$1"
+  then
diff --git a/pkgs/applications/misc/procmail/default.nix b/pkgs/applications/misc/procmail/default.nix
index dafc73925b54..6223209ff841 100644
--- a/pkgs/applications/misc/procmail/default.nix
+++ b/pkgs/applications/misc/procmail/default.nix
@@ -1,22 +1,20 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, fetchurl, fetchFromGitHub, msmtp }:
 
 stdenv.mkDerivation rec {
   pname = "procmail";
-  version = "3.22";
+  version = "3.24";
 
-  src = fetchurl {
-    url = "ftp://ftp.fu-berlin.de/pub/unix/mail/procmail/procmail-${version}.tar.gz";
-    sha256 = "05z1c803n5cppkcq99vkyd5myff904lf9sdgynfqngfk9nrpaz08";
+  src = fetchFromGitHub {
+    owner = "BuGlessRB";
+    repo = "procmail";
+    rev = "v${version}";
+    sha256 = "sha256-z0g+IeSldUSwv/W4pAQhtWiughujxsEPgDcsW9Fx3jY=";
   };
 
-  patches = [
-    ./CVE-2014-3618.patch
-    (fetchurl {
-      url = "https://sources.debian.org/data/main/p/procmail/3.22-26/debian/patches/30";
-      sha256 = "11zmz1bj0v9pay3ldmyyg7473b80h89gycrhndsgg9q50yhcqaaq";
-      name = "CVE-2017-16844";
-    })
-  ];
+  patches = [ ./autoconf-bin-lookup-path.patch ];
+
+  # procmail forwarding action relies on a package providing sendmail
+  buildInputs = [ msmtp ];
 
   # getline is defined differently in glibc now. So rename it.
   # Without the .PHONY target "make install" won't install anything on Darwin.
@@ -33,7 +31,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Mail processing and filtering utility";
-    homepage = "http://www.procmail.org/";
+    homepage = "https://github.com/BuGlessRB/procmail";
     license = licenses.gpl2;
     platforms = platforms.unix;
     maintainers = with maintainers; [ gebner ];
