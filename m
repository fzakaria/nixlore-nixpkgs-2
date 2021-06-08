From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: build in release mode instead of debug mode
Date: Tue, 08 Jun 2021 02:30:42 +0000
Message-ID: <125505.c856390250@nixpkgs.nixlore.dev>
In-Reply-To: <125505@nixpkgs.nixlore.dev>
References: <125505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125505#issuecomment-856390250
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think I figured out what's going on.

I had applied this patch to my local nixpkgs:
```diff
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 0d0bef342b0..b74b806a97a 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -229,6 +229,7 @@ stdenv.mkDerivation {
       "-opensource"

       "-release"
+      "-force-debug-info"
       "-shared"
       "-accessibility"
       "-optimized-qmake"
@@ -360,6 +361,8 @@ stdenv.mkDerivation {
         ]
     );

+  separateDebugInfo = true;
+
   postInstall =
     # Move selected outputs.
     ''
```

And apparently, `qtbase` installs this setup hook:
```bash
$ cat pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
(...)
  25   │ # Integration with CMake:
  26   │ # Set the CMake build type corresponding to how qtbase was built.
  27   │ if [ -n "@debug@" ]; then
  28   │     cmakeBuildType="Debug"
  29   │ else
  30   │     cmakeBuildType="Release"
  31   │ fi
(...)
```

Then cmake's setup hook does the following:
```bash
$ cat pkgs/development/tools/build-managers/cmake/setup-hook.sh
(...)
 106   │     # And build always Release, to ensure optimisation flags
 107   │     cmakeFlags="-DCMAKE_BUILD_TYPE=${cmakeBuildType:-Release} -DCMAKE_SKIP_BUILD_RPATH=ON $cmakeFlags"
(...)
```
This then gets picked up by the `keepassxc` build. And probably all other derivations that use qtbase and cmake as a build system!

So probably we shouldn't special case `keepassxc` here, this is probably a problem in qtbase's setup hook (or not, given that it was done on purpose...).

Closing the PR and sorry for the noise!
