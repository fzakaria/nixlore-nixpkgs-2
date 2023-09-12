From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] review comment
Date: Tue, 12 Sep 2023 18:29:07 +0000
Message-ID: <254801.patch.8f9f18464adc@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/8f9f18464adc869bc7c50fb59be22e4933d4da58
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e27927b2dce..4ed6dd640bf9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17445,12 +17445,12 @@ with pkgs;
     , nixSupport ? {}
     , ...
     } @ extraArgs:
-      callPackage ../build-support/cc-wrapper (let self = rec {
+      callPackage ../build-support/cc-wrapper (let self = {
     nativeTools = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false;
     nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
     nativePrefix = stdenv.cc.nativePrefix or "";
     noLibc = !self.nativeLibc && (self.libc == null);
-    propagateDoc = if nativeTools then false else ((stdenv.cc ? "man") && (cc ? "man"));
+    propagateDoc = if self.nativeTools then false else ((stdenv.cc ? "man") && (cc ? "man"));
 
     isGNU = cc.isGNU or false;
     isClang = cc.isClang or false;
@@ -17467,11 +17467,11 @@ with pkgs;
     , libc ? if stdenv.targetPlatform != stdenv.hostPlatform then libcCross else stdenv.cc.libc
     , ...
     } @ extraArgs:
-      callPackage ../build-support/bintools-wrapper (let self = rec {
+      callPackage ../build-support/bintools-wrapper (let self = {
     nativeTools = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false;
     nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
     nativePrefix = stdenv.cc.nativePrefix or "";
-    propagateDoc = if nativeTools then false else ((stdenv.cc ? "man") && (bintools ? "man"));
+    propagateDoc = if self.nativeTools then false else ((stdenv.cc ? "man") && (bintools ? "man"));
     noLibc = !self.nativeLibc && (self.libc == null);
 
     inherit bintools libc;
