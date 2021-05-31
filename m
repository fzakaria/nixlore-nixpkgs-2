From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Mon, 31 May 2021 09:43:21 +0000
Message-ID: <123287.c851366097@nixpkgs.nixlore.dev>
In-Reply-To: <123287@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#issuecomment-851366097
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I apply the patch
```
diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
index 1682d3206a1..23d9b1f93cc 100644
--- a/pkgs/development/libraries/arcan/default.nix
+++ b/pkgs/development/libraries/arcan/default.nix
@@ -90,10 +90,13 @@ in stdenv.mkDerivation rec {
   src = srcs.arcan;
 
   postUnpack = ''
-    # ln -sv ${luajit.src} $sourceRoot/external/git/luajit
-    ln -sv ${freetype.src} $sourceRoot/external/git/freetype
-    ln -sv ${srcs.openal} $sourceRoot/external/git/openal
-    ln -sv ${libuvc.src} $sourceRoot/external/git/libuvc
+    mkdir -p $sourceRoot/external/git/{luajit,freetype,openal,libuvc}
+    pushd $sourceRoot/external/git/
+    # cp -r ${luajit.src}/* luajit
+    # cp -r ${freetype.src}/* freetype/
+    cp -r ${srcs.openal}/* openal/
+    # cp -r ${libuvc.src}/* libuvc/
+    popd
 
     # Generate manpages
     pushd $sourceRoot/doc/
```
I get the following error when I try to build `arcan`
```
$ nix-build -A arcan
this derivation will be built:
  /nix/store/9z7sw5chiaw4rgas70892hjirkl8v4b3-arcan-0.6.1pre1+unstable=2021-05-27.drv
building '/nix/store/9z7sw5chiaw4rgas70892hjirkl8v4b3-arcan-0.6.1pre1+unstable=2021-05-27.drv'...
unpacking sources
unpacking source archive /nix/store/v066ac46wkrkgr4n4l93yx666vnlb83f-source
source root is source
/build/source/external/git /build
/build
/build/source/doc /build
/build
setting SOURCE_DATE_EPOCH to timestamp 1622149532 of file source/tests/security/shmpuncher/shmpuncher.c
patching sources
configuring
fixing cmake files...
/nix/store/yb03if8wrzdzd4f4rnmaxkj7mr58l0w5-cmake-3.19.7/nix-support/setup-hook: line 10: ./external/git/openal/utils/alsoft-config/CMakeLists.txt.tmp: Permission denied
error: builder for '/nix/store/9z7sw5chiaw4rgas70892hjirkl8v4b3-arcan-0.6.1pre1+unstable=2021-05-27.drv' failed with exit code 1
```
Do you have any suggestion of how to solve it?
