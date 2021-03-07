From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/81] bash-completion: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 01:14:10 +0000
Message-ID: <115303.patch.6d90480910cc@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/6d90480910ccfcd45178543c872616e14e6dea5f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/bash-completion/default.nix | 36 +++++++++++---------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/pkgs/shells/bash/bash-completion/default.nix b/pkgs/shells/bash/bash-completion/default.nix
index 0ebcaa9e8645..6023e7885819 100644
--- a/pkgs/shells/bash/bash-completion/default.nix
+++ b/pkgs/shells/bash/bash-completion/default.nix
@@ -1,4 +1,6 @@
-{ lib, stdenv, fetchurl
+{ lib
+, stdenv
+, fetchurl
 , fetchpatch
 , autoreconfHook
 , perl
@@ -32,7 +34,7 @@ stdenv.mkDerivation rec {
     # pkill, pwdx, renice, and reptyr completions
     ps
     python3Packages.pexpect
-    python3Packages.pytest
+    python3Packages.pytestCheckHook
     bashInteractive
   ];
 
@@ -43,21 +45,21 @@ stdenv.mkDerivation rec {
   #   because they try to touch network
   # - ignore test_ls because impure logic
   # - ignore test_screen because it assumes vt terminals exist
-  checkPhase = ''
-    pytest . \
-      ${lib.optionalString (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isAarch32) "--ignore=test/t/test_gcc.py"} \
-      --ignore=test/t/test_chsh.py \
-      --ignore=test/t/test_ether_wake.py \
-      --ignore=test/t/test_ifdown.py \
-      --ignore=test/t/test_ifstat.py \
-      --ignore=test/t/test_ifup.py \
-      --ignore=test/t/test_iperf.py \
-      --ignore=test/t/test_iperf3.py \
-      --ignore=test/t/test_nethogs.py \
-      --ignore=test/t/unit/test_unit_ip_addresses.py \
-      --ignore=test/t/test_ls.py \
-      --ignore=test/t/test_screen.py
-  '';
+  disabledTestPaths =
+    lib.optional (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isAarch32) "test/t/test_gcc.py"
+    ++ [
+      "test/t/test_chsh.py"
+      "test/t/test_ether_wake.py"
+      "test/t/test_ifdown.py"
+      "test/t/test_ifstat.py"
+      "test/t/test_ifup.py"
+      "test/t/test_iperf.py"
+      "test/t/test_iperf3.py"
+      "test/t/test_nethogs.py"
+      "test/t/unit/test_unit_ip_addresses.py"
+      "test/t/test_ls.py"
+      "test/t/test_screen.py"
+    ];
 
   prePatch = lib.optionalString stdenv.isDarwin ''
     sed -i -e 's/readlink -f/readlink/g' bash_completion completions/*
