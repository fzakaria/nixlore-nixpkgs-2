From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] cbqn: build using clang in the native case
Date: Sat, 02 Oct 2021 11:58:13 +0000
Message-ID: <140268.patch.62a615fbfb98@nixpkgs.nixlore.dev>
In-Reply-To: <140268@nixpkgs.nixlore.dev>
References: <140268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140268/commits/62a615fbfb985f8bece35db52403716b3e0ae7ef
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc generates a lot of noisy warnings which are speculative (*may* be
unintialized etc.). clang is much quieter here since it only generates a
warning if it can be sure, it seems.

In the cross case we happily use the default stdenv, since there often
is no binary cache for the clang stdenvs.
---
 pkgs/top-level/all-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19babda6ae4a..84d2e13b9891 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12830,15 +12830,25 @@ with pkgs;
   cbqn = cbqnBootstrap.phase2;
 
   cbqnBootstrap = lib.dontRecurseIntoAttrs {
+    # use clang since it produces less speculative warnings when compiling,
+    # but avoid bootstrapping a clang stdenv just for CBQN in the cross case
+    stdenv =
+      if stdenv.hostPlatform == stdenv.buildPlatform
+      then llvmPackages_latest.stdenv
+      else stdenv;
+
     phase0 = callPackage ../development/interpreters/bqn/cbqn {
+      inherit (cbqnBootstrap) stdenv;
       bqn-path = null;
     };
 
     phase1 = callPackage ../development/interpreters/bqn/cbqn {
+      inherit (cbqnBootstrap) stdenv;
       bqn-path = "${buildPackages.cbqnBootstrap.phase0}/bin/bqn";
     };
 
     phase2 = callPackage ../development/interpreters/bqn/cbqn {
+      inherit (cbqnBootstrap) stdenv;
       bqn-path = "${buildPackages.cbqnBootstrap.phase1}/bin/bqn";
     };
   };
