From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] Trying to static link bash
Date: Tue, 12 Sep 2023 18:29:08 +0000
Message-ID: <254801.patch.8eaf7cec1790@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/8eaf7cec179002be91dc8b3da77c0a2d011d0a14
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/libc.nix            | 1 +
 pkgs/os-specific/bsd/freebsd/make-derivation.nix | 4 ++--
 pkgs/os-specific/bsd/freebsd/tsort.nix           | 2 +-
 pkgs/shells/bash/5.nix                           | 2 ++
 4 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/libc.nix b/pkgs/os-specific/bsd/freebsd/libc.nix
index 21da49299fb5..1cbc8f70fee1 100644
--- a/pkgs/os-specific/bsd/freebsd/libc.nix
+++ b/pkgs/os-specific/bsd/freebsd/libc.nix
@@ -108,6 +108,7 @@ mkDerivation rec {
     sed -i -e 's| [^ ]*/libc_nonshared.a||' $out/lib/libc.so
 
     $CC -nodefaultlibs -lgcc -shared -o $out/lib/libgcc_s.so
+    $AR r $out/lib/libgcc_eh.a  # experimental
 
     NIX_CFLAGS_COMPILE+=" -B$out/lib"
     NIX_CFLAGS_COMPILE+=" -I$out/include"
diff --git a/pkgs/os-specific/bsd/freebsd/make-derivation.nix b/pkgs/os-specific/bsd/freebsd/make-derivation.nix
index 38bb81dd7ae3..2e3f80d04719 100644
--- a/pkgs/os-specific/bsd/freebsd/make-derivation.nix
+++ b/pkgs/os-specific/bsd/freebsd/make-derivation.nix
@@ -37,11 +37,11 @@ in stdenv'.mkDerivation (rec {
   HOST_SH = stdenv'.shell;
 
   # Since STRIP below is the flag
-  STRIPBIN = "${stdenv.cc.bintools.targetPrefix}strip";
+  STRIPBIN = "${stdenv'.cc.bintools.targetPrefix}strip";
 
   makeFlags = [
     "STRIP=-s" # flag to install, not command
-  ] ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "MK_WERROR=no";
+  ] ++ lib.optional (!stdenv'.hostPlatform.isFreeBSD) "MK_WERROR=no";
 
   # amd64 not x86_64 for this on unlike NetBSD
   MACHINE_ARCH = hostArchBsd;
diff --git a/pkgs/os-specific/bsd/freebsd/tsort.nix b/pkgs/os-specific/bsd/freebsd/tsort.nix
index e1eec0502638..e957bb00b062 100644
--- a/pkgs/os-specific/bsd/freebsd/tsort.nix
+++ b/pkgs/os-specific/bsd/freebsd/tsort.nix
@@ -11,5 +11,5 @@ mkDerivation {
     buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
     buildFreebsd.makeMinimal buildFreebsd.install buildPackages.mandoc buildPackages.groff  # TODO bmake???
   ];
-  outputs = [ "out" ] ++ lib.optionals (hostVersion == "frebsd14") [ "test" ];
+  outputs = [ "out" ] ++ lib.optionals (hostVersion == "freebsd14") [ "test" ];
 }
diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 3c4fb83e3e4e..a026785c5015 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -87,6 +87,8 @@ stdenv.mkDerivation rec {
     "bash_cv_termcap_lib=libncurses"
   ] ++ lib.optionals (stdenv.hostPlatform.libc == "musl") [
     "--disable-nls"
+  ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    "bash_cv_getenv_redef=no"
   ];
 
   strictDeps = true;
