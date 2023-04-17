From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] vim: Fix rvim :diffpatch security issue
Date: Mon, 17 Apr 2023 15:51:34 +0000
Message-ID: <226665.patch.2d0cb31053f4@nixpkgs.nixlore.dev>
In-Reply-To: <226665@nixpkgs.nixlore.dev>
References: <226665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226665/commits/2d0cb31053f4db49efaca62edf3bc33bf9a4bb8b
X-GitHub-Login: PhilippWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/common.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index 66369c266d60..633392fffb3e 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -1,12 +1,20 @@
-{ lib, fetchFromGitHub }:
+{ lib, fetchFromGitHub, fetchpatch, applyPatches }:
 rec {
   version = "9.0.0609";
 
-  src = fetchFromGitHub {
-    owner = "vim";
-    repo = "vim";
-    rev = "v${version}";
-    hash = "sha256-UBj3pXY6rdekKnCX/V/4o8LLBMZkNs1U4Z4KuvisIYQ=";
+  src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "vim";
+      repo = "vim";
+      rev = "v${version}";
+      hash = "sha256-UBj3pXY6rdekKnCX/V/4o8LLBMZkNs1U4Z4KuvisIYQ=";
+    };
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/vim/vim/commit/23a971da506249fc8388f06cd5c011b83406ac5c.patch";
+        hash = "sha256-G9WiIU6gyIsfL6KL4qku3sgxtp0aitol60VJSUmSKdo=";
+      })
+    ];
   };
 
   enableParallelBuilding = true;
