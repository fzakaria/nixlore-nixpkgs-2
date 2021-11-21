From: "alyaeanyx" <alexandra.hollmeier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] bsdiff: fix patch
Date: Sun, 21 Nov 2021 12:16:17 +0000
Message-ID: <146866.patch.5af994f4f340@nixpkgs.nixlore.dev>
In-Reply-To: <146866@nixpkgs.nixlore.dev>
References: <146866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146866/commits/5af994f4f340985709dbe2e380ee838cd9715c1d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 200ffaa0727c1f5c09f2f76fdf1a607b6c83d0ec)
---
 pkgs/tools/compression/bsdiff/CVE-2020-14315.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/compression/bsdiff/CVE-2020-14315.patch b/pkgs/tools/compression/bsdiff/CVE-2020-14315.patch
index dabb8deee00a..bb7ff41284eb 100644
--- a/pkgs/tools/compression/bsdiff/CVE-2020-14315.patch
+++ b/pkgs/tools/compression/bsdiff/CVE-2020-14315.patch
@@ -31,7 +31,7 @@ Bug-Debian: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=964796
   * Copyright 2003-2005 Colin Percival
   * All rights reserved
   *
-@@ -24,56 +26,149 @@
+@@ -24,56 +26,148 @@
   * POSSIBILITY OF SUCH DAMAGE.
   */
  
@@ -97,7 +97,7 @@ Bug-Debian: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=964796
 +{
 +	off_t result;
 +
-+#if __GNUC__ >= 5 || \
++#if __GNUC__ >= 5
 +	if (__builtin_add_overflow(a, b, &result))
 +		errx(1, "Corrupt patch");
 +#else
