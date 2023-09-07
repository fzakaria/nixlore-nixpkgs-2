From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Revert "tests.cc-wrapper: filter unavailable gcc"
Date: Thu, 07 Sep 2023 00:49:46 +0000
Message-ID: <253752.patch.bcd62ff9eb0c@nixpkgs.nixlore.dev>
In-Reply-To: <253752@nixpkgs.nixlore.dev>
References: <253752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253752/commits/bcd62ff9eb0c07280063388847cf640c4c27ca10
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d33a309f2c9f85c28cb897e623503f210057a77a.

commit caused ofborg-eval to fail with

```
$ nix-build pkgs/top-level/release.nix -A tests.cc-wrapper.gcc10Stdenv.aarch64-darwin
       error: evaluation aborted with the following error message: 'cannot find attribute `tests.cc-wrapper.gcc10Stdenv''
```

on the 3 other platfomrs the attr is there
---
 pkgs/test/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 41be8cce9c96..8bc9a7844ff5 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -27,11 +27,7 @@ with pkgs;
         (stdenv.buildPlatform.isLinux && stdenv.buildPlatform.isx86_64) &&
         (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64)
       )) [
-        # Is a throw
         (filter (n: !lib.hasSuffix "MultiStdenv" n))
-      ] ++ [
-        # Has to be after the previous filter
-        (filter (n: lib.meta.availableOn stdenv.hostPlatform pkgs.${n}.cc ))
       ]);
     in lib.genAttrs pkgSets (name: callPackage ./cc-wrapper { stdenv = pkgs.${name}; });
   in recurseIntoAttrs {
