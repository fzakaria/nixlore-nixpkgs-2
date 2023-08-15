From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] gccFun: allow to specify the version of gcc
Date: Tue, 15 Aug 2023 08:57:59 +0000
Message-ID: <249301.patch.723cd01823b9@nixpkgs.nixlore.dev>
In-Reply-To: <249301@nixpkgs.nixlore.dev>
References: <249301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249301/commits/723cd01823b985f1fe302e3073bc4b3999cc8157
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit causes `gccFun` to use `callPackage` with an argument
`gcc_major_version` to indicate which version of gcc is desired.  It
defaults to `default-gcc-version`.
---
 pkgs/top-level/all-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3bd0a58a4d59..c7d2d9449787 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15602,7 +15602,10 @@ with pkgs;
     else 12;
   inherit ({
       gcc = pkgs.${"gcc${toString default-gcc-version}"};
-      gccFun = callPackage (../development/compilers/gcc + "/${toString default-gcc-version}");
+      gccFun =
+        callPackage
+          ({ gcc_major_version }: callPackage (../development/compilers/gcc + "/${gcc_major_version}"))
+          { gcc_major_version = toString default-gcc-version; };
     }) gcc gccFun;
   gcc-unwrapped = gcc.cc;
 
