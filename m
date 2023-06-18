From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] nodejs_20: remove upstreamed patch
Date: Sun, 18 Jun 2023 07:59:40 +0000
Message-ID: <238377.patch.2c88411556d0@nixpkgs.nixlore.dev>
In-Reply-To: <238377@nixpkgs.nixlore.dev>
References: <238377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238377/commits/2c88411556d0cc612b31e2d12cd30c82bd5a996e
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/cross-patches.nix | 10 ----------
 pkgs/development/web/nodejs/v18.nix           | 13 +++++++++----
 pkgs/development/web/nodejs/v20.nix           |  4 +---
 3 files changed, 10 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/development/web/nodejs/cross-patches.nix

diff --git a/pkgs/development/web/nodejs/cross-patches.nix b/pkgs/development/web/nodejs/cross-patches.nix
deleted file mode 100644
index f6169db6f549..000000000000
--- a/pkgs/development/web/nodejs/cross-patches.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-{ fetchpatch }:
-[
-  # Fixes target toolchain arguments being passed to the host toolchain when
-  # cross-compiling. For example, -m64 is not available on aarch64.
-  (fetchpatch {
-    name = "common-gypi-cross.patch";
-    url = "https://github.com/nodejs/node/pull/48597.patch";
-    hash = "sha256-FmHmwlTxPw5mTW6t4zuy9vr4FxopjU4Kx+F1aqabG1s=";
-  })
-]
diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
index 9af08413fcaf..0eb1ab4ce3f6 100644
--- a/pkgs/development/web/nodejs/v18.nix
+++ b/pkgs/development/web/nodejs/v18.nix
@@ -1,12 +1,10 @@
-{ callPackage, openssl, python3, enableNpm ? true }:
+{ callPackage, fetchpatch, openssl, python3, enableNpm ? true }:
 
 let
   buildNodejs = callPackage ./nodejs.nix {
     inherit openssl;
     python = python3;
   };
-
-  crossPatches = callPackage ./cross-patches.nix { };
 in
 buildNodejs {
   inherit enableNpm;
@@ -18,5 +16,12 @@ buildNodejs {
     ./revert-arm64-pointer-auth.patch
     ./node-npm-build-npm-package-logic.patch
     ./trap-handler-backport.patch
-  ] ++ crossPatches;
+    # Fixes target toolchain arguments being passed to the host toolchain when
+    # cross-compiling. For example, -m64 is not available on aarch64.
+    (fetchpatch {
+      name = "common-gypi-cross.patch";
+      url = "https://github.com/nodejs/node/pull/48597.patch";
+      hash = "sha256-FmHmwlTxPw5mTW6t4zuy9vr4FxopjU4Kx+F1aqabG1s=";
+    })
+  ];
 }
diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
index 83113140a8f3..658240e4f1c2 100644
--- a/pkgs/development/web/nodejs/v20.nix
+++ b/pkgs/development/web/nodejs/v20.nix
@@ -5,8 +5,6 @@ let
     inherit openssl;
     python = python3;
   };
-
-  crossPatches = callPackage ./cross-patches.nix { };
 in
 buildNodejs {
   inherit enableNpm;
@@ -17,5 +15,5 @@ buildNodejs {
     ./disable-darwin-v8-system-instrumentation-node19.patch
     ./bypass-darwin-xcrun-node16.patch
     ./node-npm-build-npm-package-logic.patch
-  ] ++ crossPatches;
+  ];
 }
