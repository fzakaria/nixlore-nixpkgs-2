From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] gcc: un-factor (x: (lowPrio (wrapCC x)))
Date: Tue, 15 Aug 2023 08:58:03 +0000
Message-ID: <249301.patch.7077352ebbcc@nixpkgs.nixlore.dev>
In-Reply-To: <249301@nixpkgs.nixlore.dev>
References: <249301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249301/commits/7077352ebbccbba6178d9dcd34c6fd62a7bdc288
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit simply changes

```
pkg = lowPrio (wrapCC ... )
```

into

```
pkg = ...
```

and wraps the sole occurrence of `pkg` with `lowPrio (wrapCC ... )`.
It has no effect on eval.  I am placing it in a separate commit
simply to make the next commit easier to understand.
---
 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40c7a357332d..88742dfa0172 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15736,7 +15736,7 @@ with pkgs;
     (lib.listToAttrs (map (version:
       let atLeast = lib.versionAtLeast version;
           attrName = "gcc${lib.replaceStrings ["."] [""] version}";
-          pkg = lowPrio (wrapCC (callPackage (../development/compilers/gcc + "/${version}") ({
+          pkg = callPackage (../development/compilers/gcc + "/${version}") ({
             inherit noSysDirs;
             reproducibleBuild = true;
             profiledCompiler = false;
@@ -15761,8 +15761,8 @@ with pkgs;
           } // lib.optionalAttrs (atLeast "6" && !(atLeast "9")) {
             # gcc 10 is too strict to cross compile gcc <= 8
             stdenv = if (stdenv.targetPlatform != stdenv.buildPlatform) && stdenv.cc.isGNU then gcc7Stdenv else stdenv;
-          })));
-      in lib.nameValuePair attrName pkg
+          });
+      in lib.nameValuePair attrName (lowPrio (wrapCC pkg))
     ) [ "4.8" "4.9" "6" "7" "8" "9" "10" "11" "12" "13" ]))
     gcc48 gcc49 gcc6 gcc7 gcc8 gcc9 gcc10 gcc11 gcc12 gcc13;
 
