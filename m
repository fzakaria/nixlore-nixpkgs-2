From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] sysstat: add patch for CVE-2023-33204
Date: Tue, 22 Aug 2023 07:33:22 +0000
Message-ID: <250698.patch.87e5632cd0db@nixpkgs.nixlore.dev>
In-Reply-To: <250698@nixpkgs.nixlore.dev>
References: <250698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250698/commits/87e5632cd0dbd3cd9b5178ed67068839e370eb0b
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/sysstat/CVE-2023-33204.patch        | 34 +++++++++++++++++++
 pkgs/os-specific/linux/sysstat/default.nix    |  9 ++++-
 2 files changed, 42 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/sysstat/CVE-2023-33204.patch

diff --git a/pkgs/os-specific/linux/sysstat/CVE-2023-33204.patch b/pkgs/os-specific/linux/sysstat/CVE-2023-33204.patch
new file mode 100644
index 0000000000000..37f18c4a5f5df
--- /dev/null
+++ b/pkgs/os-specific/linux/sysstat/CVE-2023-33204.patch
@@ -0,0 +1,34 @@
+a composite of 954ff2e2673cef48f0ed44668c466eab041db387 and its merge
+commit 6f8dc568e6ab072bb8205b732f04e685bf9237c0 which includes a fixup.
+github's `.patch` urls don't handle this case well, hence patch is
+in-repo.
+
+diff --git a/common.c b/common.c
+index a3d31a5f..8c3d28af 100644
+--- a/common.c
++++ b/common.c
+@@ -447,15 +447,17 @@ int check_dir(char *dirname)
+ void check_overflow(unsigned int val1, unsigned int val2,
+ 		    unsigned int val3)
+ {
+-	if ((unsigned long long) val1 * (unsigned long long) val2 *
+-	    (unsigned long long) val3 > UINT_MAX) {
++	if ((val1 != 0) && (val2 != 0) && (val3 != 0) &&
++	    (((unsigned long long) UINT_MAX / (unsigned long long) val1 <
++	      (unsigned long long) val2) ||
++	     ((unsigned long long) UINT_MAX / ((unsigned long long) val1 * (unsigned long long) val2) <
++	      (unsigned long long) val3))) {
+ #ifdef DEBUG
+-		fprintf(stderr, "%s: Overflow detected (%llu). Aborting...\n",
+-			__FUNCTION__, (unsigned long long) val1 * (unsigned long long) val2 *
+-			(unsigned long long) val3);
++		fprintf(stderr, "%s: Overflow detected (%u,%u,%u). Aborting...\n",
++			__FUNCTION__, val1, val2, val3);
+ #endif
+-	exit(4);
+-		}
++		exit(4);
++	}
+ }
+ 
+ #ifndef SOURCE_SADC
diff --git a/pkgs/os-specific/linux/sysstat/default.nix b/pkgs/os-specific/linux/sysstat/default.nix
index ce7aa5f753f2e..b92f31972678d 100644
--- a/pkgs/os-specific/linux/sysstat/default.nix
+++ b/pkgs/os-specific/linux/sysstat/default.nix
@@ -22,7 +22,14 @@ stdenv.mkDerivation rec {
   makeFlags = [ "SYSCONFIG_DIR=$(out)/etc" "IGNORE_FILE_ATTRIBUTES=y" "CHOWN=true" ];
   installTargets = [ "install_base" "install_nls" "install_man" ];
 
-  patches = [ ./install.patch ];
+  patches = [
+    # 12.6.2 already addresses CVE-2022-39377 (see
+    # c1e631eddc50c04e4dcea169ba396bee2bd6b0ab and
+    # following commits), though helpfully this is
+    # not mentioned anywhere
+    ./CVE-2023-33204.patch
+    ./install.patch
+  ];
 
   meta = {
     homepage = "http://sebastien.godard.pagesperso-orange.fr/";
