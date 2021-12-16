From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] busybox: enable tests
Date: Thu, 16 Dec 2021 23:29:51 +0000
Message-ID: <151035.patch.82727ce35c83@nixpkgs.nixlore.dev>
In-Reply-To: <151035@nixpkgs.nixlore.dev>
References: <151035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151035/commits/82727ce35c83854f22dd3aa10af9a903041d5ff8
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/busybox/default.nix | 36 +++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index 7aaedb5b1acd..f3c9f7522305 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -147,7 +147,41 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  doCheck = false; # tries to access the net
+  enableParallelChecking = false;
+  doCheck = true;
+  preCheck = ''
+    export SKIP_KNOWN_BUGS=1
+    export SKIP_INTERNET_TESTS=1
+
+    # tests rely on external tools we'd rather not depend on
+    rm testsuite/unzip.tests \
+      testsuite/hostname/hostname-works\
+      testsuite/hostname/hostname-s-works
+
+    # trips up on SIGPIPE issues from https://github.com/NixOS/nix/issues/2803
+    # resulting in a never-terminating `yes`
+    rm testsuite/md5sum.tests testsuite/sha*sum.tests
+
+    # build environment won't have /usr/bin and won't be able
+    # to create suid files
+    sed -i -e '/cpio -p with absolute paths/iSKIP=1;' \
+      -e '/cpio restores suid/iSKIP=1;' \
+      testsuite/cpio.tests
+
+    # won't work when our coreutils is also a multi-call-binary
+    sed -i '/start-stop-daemon with both -x and -a/iSKIP=1;' \
+      testsuite/start-stop-daemon.tests
+
+    # build environment won't have `ls` in the "default path" but
+    # should have `sh`
+    sed -i 's/\bls\b/sh/g' testsuite/which/which-uses-default-path
+
+    # help tests find tools in non-standard locations
+    substituteInPlace testsuite/date/date-works-1 \
+      --replace '/bin/date' "$(type -P date)"
+    substituteInPlace testsuite/pwd/pwd-prints-working-directory \
+      --replace '`which pwd`' "$(type -P pwd)"
+  '';
 
   meta = with lib; {
     description = "Tiny versions of common UNIX utilities in a single small executable";
