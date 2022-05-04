From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfortran: fix wrapper host/target offset for cross
Date: Wed, 04 May 2022 00:11:39 +0000
Message-ID: <171466.patch.338ed797fe4a@nixpkgs.nixlore.dev>
In-Reply-To: <171466@nixpkgs.nixlore.dev>
References: <171466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171466/commits/338ed797fe4a2caa02f7bb4568627ac1f71e0f84
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use correct host/target offset for gfortran wrapper, since stdenv
has an implicit offset of -1.

Fixes e.g. pkgsCross.aarch64-multiplatform.buildPackages.gfortran
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7bb61f742383..649c4fec9f1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12694,7 +12694,7 @@ with pkgs;
   gcc_latest = gcc11;
 
   # Use the same GCC version as the one from stdenv by default
-  gfortran = wrapCC (gccStdenv.cc.cc.override {
+  gfortran = wrapCC (gcc.cc.override {
     name = "gfortran";
     langFortran = true;
     langCC = false;
