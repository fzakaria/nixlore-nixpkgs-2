From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_{13,git}.clang: build clang-tools-extra
Date: Thu, 02 Dec 2021 01:49:36 +0000
Message-ID: <148232.patch.a53ee895585e@nixpkgs.nixlore.dev>
In-Reply-To: <148232@nixpkgs.nixlore.dev>
References: <148232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148232/commits/a53ee895585e01e1eba530f97d97e823317d2acb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already done for previous versions of clang which use
a release tarball, but must be done differently for the more
recent versions which use fetchFromGitHub.

Fixes clang-tools clangd wrapper

(cherry picked from commit dd8ad828de283d4bb71fe67689581989549f8421)
---
 pkgs/development/compilers/llvm/13/clang/default.nix  | 2 ++
 pkgs/development/compilers/llvm/git/clang/default.nix | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/llvm/13/clang/default.nix b/pkgs/development/compilers/llvm/13/clang/default.nix
index 78c2831a2f35..a775af3031b7 100644
--- a/pkgs/development/compilers/llvm/13/clang/default.nix
+++ b/pkgs/development/compilers/llvm/13/clang/default.nix
@@ -44,6 +44,8 @@ let
     ];
 
     postPatch = ''
+      (cd tools && ln -s ../../clang-tools-extra extra)
+
       sed -i -e 's/DriverArgs.hasArg(options::OPT_nostdlibinc)/true/' \
              -e 's/Args.hasArg(options::OPT_nostdlibinc)/true/' \
              lib/Driver/ToolChains/*.cpp
diff --git a/pkgs/development/compilers/llvm/git/clang/default.nix b/pkgs/development/compilers/llvm/git/clang/default.nix
index 78c2831a2f35..a775af3031b7 100644
--- a/pkgs/development/compilers/llvm/git/clang/default.nix
+++ b/pkgs/development/compilers/llvm/git/clang/default.nix
@@ -44,6 +44,8 @@ let
     ];
 
     postPatch = ''
+      (cd tools && ln -s ../../clang-tools-extra extra)
+
       sed -i -e 's/DriverArgs.hasArg(options::OPT_nostdlibinc)/true/' \
              -e 's/Args.hasArg(options::OPT_nostdlibinc)/true/' \
              lib/Driver/ToolChains/*.cpp
