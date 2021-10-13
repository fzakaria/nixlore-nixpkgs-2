From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/27] busybox/sandbox-shell: fix eval on sparc64
Date: Wed, 13 Oct 2021 03:38:50 +0000
Message-ID: <141448.patch.b411f7e49fc4@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/b411f7e49fc4f2cedba1a8ed56c77503e72e0ac1
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/busybox/sandbox-shell.nix | 3 +--
 pkgs/stdenv/linux/make-bootstrap-tools.nix       | 1 -
 pkgs/top-level/all-packages.nix                  | 3 +--
 3 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/busybox/sandbox-shell.nix b/pkgs/os-specific/linux/busybox/sandbox-shell.nix
index db329d05f733..488fd6aa77f4 100644
--- a/pkgs/os-specific/linux/busybox/sandbox-shell.nix
+++ b/pkgs/os-specific/linux/busybox/sandbox-shell.nix
@@ -1,8 +1,7 @@
-{ stdenv, busybox }:
+{ busybox }:
 
 # Minimal shell for use as basic /bin/sh in sandbox builds
 busybox.override {
-  useMusl = (!stdenv.targetPlatform.isRiscV && !stdenv.targetPlatform.isSparc);
   enableStatic = true;
   enableMinimal = true;
   extraConfig = ''
diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index c2bfea368ab0..6b81e9551c55 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -19,7 +19,6 @@ in with pkgs; rec {
   tarMinimal = gnutar.override { acl = null; };
 
   busyboxMinimal = busybox.override {
-    useMusl = (!stdenv.targetPlatform.isRiscV && !stdenv.targetPlatform.isSparc);
     enableStatic = true;
     enableMinimal = true;
     extraConfig = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0609364b3c4b..eb05a49c65e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21451,8 +21451,7 @@ with pkgs;
 
   busybox = callPackage ../os-specific/linux/busybox { };
   busybox-sandbox-shell = callPackage ../os-specific/linux/busybox/sandbox-shell.nix {
-    # musl roadmap has RISC-V support projected for 1.1.20
-    busybox = if !stdenv.hostPlatform.isRiscV && stdenv.hostPlatform.libc != "bionic"
+    busybox = if !stdenv.hostPlatform.isSparc && stdenv.hostPlatform.libc != "bionic"
               then pkgsStatic.busybox
               else busybox;
   };
