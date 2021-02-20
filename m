From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix cross-compile support
Date: Sat, 20 Feb 2021 02:18:31 +0000
Message-ID: <105478.rc579574536@nixpkgs.nixlore.dev>
In-Reply-To: <105478.rc579573484@nixpkgs.nixlore.dev>
References: <105478@nixpkgs.nixlore.dev> <105478.rc579573484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105478#discussion_r579574536
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -114,7 +114,8 @@ stdenv.mkDerivation {
>      then ./darwin-1.55-no-system-python.patch
>      else ./darwin-no-system-python.patch)
>    ++ optional (and (versionAtLeast version "1.70") (!versionAtLeast version "1.73")) ./cmake-paths.patch
> -  ++ optional (versionAtLeast version "1.73") ./cmake-paths-173.patch;
> +  ++ optional (versionAtLeast version "1.73") ./cmake-paths-173.patch
> +  ++ optional (stdenv.hostPlatform != stdenv.buildPlatform) ./cross.patch;

Heads up that this probably won't apply to all versions, I only tested this on 1.75.

```diff
index ca0b08d58..5d4105ffe 100755
--- a/bootstrap.sh
+++ b/bootstrap.sh
@@ -225,4 +225,4 @@
   pwd=`pwd`
-  (cd "$my_dir/tools/build/src/engine" && ./build.sh)
+  (cd "$my_dir/tools/build/src/engine" && CXX="$CXX_FOR_BUILD" ./build.sh)
   if [ $? -ne 0 ]; then
```
