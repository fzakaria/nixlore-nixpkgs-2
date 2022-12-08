From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add jq to common-path
Date: Thu, 08 Dec 2022 20:37:40 +0000
Message-ID: <205183.patch.3c7dcf60a0e2@nixpkgs.nixlore.dev>
In-Reply-To: <205183@nixpkgs.nixlore.dev>
References: <205183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205183/commits/3c7dcf60a0e2fdeb8860d3d6ce40c140f9e76577
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix      | 6 ++++++
 pkgs/stdenv/generic/common-path.nix | 2 ++
 pkgs/stdenv/linux/default.nix       | 4 ++--
 3 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 9a7cd9aa9dee..b6d3c8fb2931 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -487,6 +487,8 @@ rec {
           libiconv
           brotli.lib
           file
+          jq.bin
+          oniguruma.lib # dep of jq
         ] ++ lib.optional haveKRB5 libkrb5) ++
         (with pkgs."${finalLlvmPackages}"; [
           libcxx
@@ -563,6 +565,8 @@ rec {
           libiconv
           brotli.lib
           file
+          jq.bin
+          oniguruma.lib # dep of jq
         ] ++ lib.optional haveKRB5 libkrb5) ++
         (with pkgs."${finalLlvmPackages}"; [
           libcxx
@@ -745,6 +749,8 @@ rec {
         cc.expand-response-params
         libxml2.out
         file
+        jq.bin
+        oniguruma.lib # dep of jq
       ] ++ lib.optional haveKRB5 libkrb5
       ++ lib.optionals localSystem.isAarch64 [
         pkgs.updateAutotoolsGnuConfigScriptsHook
diff --git a/pkgs/stdenv/generic/common-path.nix b/pkgs/stdenv/generic/common-path.nix
index 8c1acfb50dd6..578d1f3d2d47 100644
--- a/pkgs/stdenv/generic/common-path.nix
+++ b/pkgs/stdenv/generic/common-path.nix
@@ -13,6 +13,8 @@
   pkgs.patch
   pkgs.xz.bin
 
+  pkgs.jq.bin
+
   # The `file` command is added here because an enormous number of
   # packages have a vendored dependency upon `file` in their
   # `./configure` script, due to libtool<=2.4.6, or due to
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index dbaff342fb1a..ca929cc6ee12 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -426,11 +426,11 @@ in
         # Simple executable tools
         concatMap (p: [ (getBin p) (getLib p) ]) [
             gzip bzip2 xz bash binutils.bintools coreutils diffutils findutils
-            gawk gmp gnumake gnused gnutar gnugrep gnupatch patchelf ed file
+            gawk gmp gnumake gnused gnutar gnugrep gnupatch patchelf ed file jq
           ]
         # Library dependencies
         ++ map getLib (
-            [ attr acl zlib pcre libidn2 libunistring ]
+            [ attr acl zlib pcre libidn2 libunistring oniguruma /*dep of jq*/ ]
             ++ lib.optional (gawk.libsigsegv != null) gawk.libsigsegv
           )
         # More complicated cases
