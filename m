From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Tue, 31 Oct 2023 20:55:59 +0000
Message-ID: <258614.c1788023283@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1788023283
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for my above suggestion is that the diff between the git directory and the 17 directory at the end of this PR is minimal as expected.

Expand for diff
```diff
$ git diff --no-index git 17 
diff --git a/git/clang/default.nix b/17/clang/default.nix
index 61034dbc37b0..5aba9f2c7c69 100644
--- a/git/clang/default.nix
+++ b/17/clang/default.nix
@@ -71,7 +71,7 @@ let
       ln -sv $out/bin/clang $out/bin/cpp
 
       mkdir -p $lib/lib/clang
-      mv $lib/lib/18 $lib/lib/clang/18
+      mv $lib/lib/17 $lib/lib/clang/17
 
       # Move libclang to 'lib' output
       moveToOutput "lib/libclang.*" "$lib"
diff --git a/git/default.nix b/17/default.nix
index 755c2e6bb15b..340593512a25 100644
--- a/git/default.nix
+++ b/17/default.nix
@@ -17,12 +17,7 @@
     else pkgs.bintools
 , darwin
 # LLVM release information; specify one of these but not both:
-, gitRelease ? {
-  version = "18.0.0";
-  rev = "6f44f87011cd52367626cac111ddbb2d25784b90";
-  rev-version = "unstable-2023-10-04";
-  sha256 = "sha256-CqsCDlzg8I2c9BybKP7B5nfHiQWktqgVavrfiYkjkx4=";
-}
+, gitRelease ? null
   # i.e.:
   # {
   #   version = /* i.e. "15.0.0" */;
@@ -30,7 +25,7 @@
   #   rev-version = /* human readable version; i.e. "unstable-2022-26-07" */;
   #   sha256 = /* checksum for this release, can omit if specifying your own `monorepoSrc` */;
   # }
-, officialRelease ? null
+, officialRelease ? { version = "17.0.2"; sha256 = "08w6mksm7mkws3hhhsy5gg881b4whr6abrshmh6q4c32qlni94nn"; }
   # i.e.:
   # {
   #   version = /* i.e. "15.0.0" */;

```
