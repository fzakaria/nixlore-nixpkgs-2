From: "Blake Sweeney" <blakes.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chicken: build chicken 5 on darwin
Date: Fri, 09 Sep 2022 21:07:49 +0000
Message-ID: <190564.patch.fa205c1130cd@nixpkgs.nixlore.dev>
In-Reply-To: <190564@nixpkgs.nixlore.dev>
References: <190564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190564/commits/fa205c1130cd6b8e6a8d4eee72f5ad2d56ab68d7
X-GitHub-Login: blakesweeney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chicken does not build on darwin and produces this error:

> error:
/nix/store/jj5wqyck2q340c3xfmkjqnzis10hsjhv-cctools-binutils-darwin-949.0.1/bin/install_name_tool:
changing install names or rpaths can't be redone for:
/nix/store/zggb0p4dvbshvnf4rwbzdgixmvzdkhzv-chicken-5.3.0/bin/chicken-install
(for architecture x86_64) because larger updated load commands do not
fit (the program must be relinked, and you may need to use -headerpad or
-headerpad_max_install_names)

In order to pass the -headerpad_max_install_names, and get the build to
work, the option must be added to LINKER_OPTIONS.
---
 pkgs/development/compilers/chicken/5/chicken.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/chicken/5/chicken.nix b/pkgs/development/compilers/chicken/5/chicken.nix
index 0df2476c4ba2..c86731c49363 100644
--- a/pkgs/development/compilers/chicken/5/chicken.nix
+++ b/pkgs/development/compilers/chicken/5/chicken.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
   ] ++ (lib.optionals stdenv.isDarwin [
     "XCODE_TOOL_PATH=${darwin.binutils.bintools}/bin"
     "C_COMPILER=$(CC)"
+    "LINKER_OPTIONS=-headerpad_max_install_names"
   ]);
 
   nativeBuildInputs = [
