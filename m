From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldgallery: build fails on Darwin
Date: Thu, 13 May 2021 13:10:03 +0000
Message-ID: <122681.c840547980@nixpkgs.nixlore.dev>
In-Reply-To: <122681@nixpkgs.nixlore.dev>
References: <122681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122681#issuecomment-840547980
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the patch

```diff
diff --git a/pkgs/tools/graphics/ldgallery/viewer/default.nix b/pkgs/tools/graphics/ldgallery/viewer/default.nix
index 9559120069f..851fd6ffb9d 100644
--- a/pkgs/tools/graphics/ldgallery/viewer/default.nix
+++ b/pkgs/tools/graphics/ldgallery/viewer/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, pkgs, nodejs-12_x, pandoc }:
+{ lib, stdenv, fetchFromGitHub, pkgs, nodejs-12_x, pandoc, darwin }:

 with lib;

@@ -24,6 +24,7 @@ let
   nodePkg = nodePackages.package.override {
     src = "${sourcePkg}/viewer";
     postInstall = "npm run build";
+    buildInputs = optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.CoreServices ];
   };

 in
```

I got 

```
Preprocessing executable 'ldgallery' for ldgallery-compiler-2.0..
Building executable 'ldgallery' for ldgallery-compiler-2.0..
[1 of 2] Compiling Paths_ldgallery_compiler ( dist/build/ldgallery/autogen/Paths_ldgallery_compiler.hs, dist/build/ldgallery/ldgallery-tmp/Paths_ldgallery_compiler.o )
[2 of 2] Compiling Main             ( app/Main.hs, dist/build/ldgallery/ldgallery-tmp/Main.o )
Linking dist/build/ldgallery/ldgallery ...
ld: library not found for -lHSldgallery-compiler-2.0-2lO6aXNnIopDXBwUSeLDzh
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
`cc' failed in phase `Linker'. (Exit code: 1)
error: builder for '/nix/store/46c2klf818b0lz013bf4zz2rn7qszq0p-ldgallery-2.0.drv' failed with exit code 1
```
