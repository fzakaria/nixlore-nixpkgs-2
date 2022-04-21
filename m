From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pjsip: enable tests
Date: Thu, 21 Apr 2022 00:04:04 +0000
Message-ID: <169498.patch.c79723d2eb8a@nixpkgs.nixlore.dev>
In-Reply-To: <169498@nixpkgs.nixlore.dev>
References: <169498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169498/commits/c79723d2eb8ad6ba9539fcfd4a5ad269218ada22
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/pjsip/default.nix | 39 ++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
index 6406337541f8..9556c264a3e9 100644
--- a/pkgs/applications/networking/pjsip/default.nix
+++ b/pkgs/applications/networking/pjsip/default.nix
@@ -1,4 +1,12 @@
-{ lib, stdenv, fetchFromGitHub, openssl, libsamplerate, alsa-lib, AppKit, fetchpatch }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, openssl
+, libsamplerate
+, alsa-lib
+, AppKit
+, fetchpatch
+}:
 
 stdenv.mkDerivation rec {
   pname = "pjsip";
@@ -20,6 +28,25 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  postPatch = ''
+    # disable some tests that won't work in nix's build environment
+    # (but have been checked to work outside it). not all parts of the
+    # tests have simple ways to skip
+
+    sed -i \
+      -e '/^static int perform_test(/{:x; n; s@{@{ if(strstr(title,"srflx")) { PJ_LOG(3,(THIS_FILE, INDENT "SKIP")); return 0;}@; Tx;}' \
+      -e '/Iterate each test item/{:y; n; s@{@{ if(strstr(sess_cfg[i].title,"all candidates")||strstr(sess_cfg[i].title,"srflx")) { PJ_LOG(3,(THIS_FILE, INDENT "SKIP")); continue;}@; Ty;}' \
+      -e '/^static int perform_trickle_test(/{:z; n; s@{@{ if(strstr(title,"host+turn")) { PJ_LOG(3,(THIS_FILE, INDENT "SKIP")); return 0;}@; Tz;}' \
+      pjnath/src/pjnath-test/ice_test.c
+    sed -i \
+      -e '/^#define INCLUDE_CONCUR_TEST/c#define INCLUDE_CONCUR_TEST 0' \
+      pjnath/src/pjnath-test/test.h
+    sed -i \
+      -e '/^#define INCLUDE_TCP_TEST/c#define INCLUDE_TCP_TEST 0' \
+      -e '/^#define INCLUDE_TSX_DESTROY_TEST/c#define INCLUDE_TSX_DESTROY_TEST 0' \
+      pjsip/src/test/test.h
+  '';
+
   buildInputs = [ openssl libsamplerate ]
     ++ lib.optional stdenv.isLinux alsa-lib
     ++ lib.optional stdenv.isDarwin AppKit;
@@ -28,6 +55,16 @@ stdenv.mkDerivation rec {
     export LD=$CC
   '';
 
+  doCheck = true;
+  checkTarget = [
+    "pjlib-test"
+    "pjlib-util-test"
+    "pjnath-test"
+    "pjmedia-test"
+    "pjsip-test"
+  ];
+  enableParallelChecking = true;
+
   postInstall = ''
     mkdir -p $out/bin
     cp pjsip-apps/bin/pjsua-* $out/bin/pjsua
