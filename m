From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12.1.1 is broken
Date: Fri, 28 Aug 2020 10:12:40 +0000
Message-ID: <96490.c682445680@nixpkgs.nixlore.dev>
In-Reply-To: <96490@nixpkgs.nixlore.dev>
References: <96490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96490#issuecomment-682445680
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I played a bit around and tried to add `qtbase` to fix the missing library:
```patch
diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index 94d72eec6ae..7cccc5ed307 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -22,6 +22,7 @@
 , lang ? "en"
 , libGL
 , libGLU
+, qtbase
 }:
 
 let
@@ -57,6 +58,7 @@ stdenv.mkDerivation rec {
     zlib
     libGL
     libGLU
+    qtbase
   ] ++ (with xorg; [
     libX11
     libXext
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bcd653f6871..9ff78cc027b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25709,7 +25709,7 @@ in
   magma = callPackage ../development/libraries/science/math/magma { };
   clmagma = callPackage ../development/libraries/science/math/clmagma { };
 
-  mathematica = callPackage ../applications/science/math/mathematica { };
+  mathematica = libsForQt5.callPackage ../applications/science/math/mathematica { };
   mathematica9 = callPackage ../applications/science/math/mathematica/9.nix { };
   mathematica10 = callPackage ../applications/science/math/mathematica/10.nix { };
   mathematica11 = callPackage ../applications/science/math/mathematica/11.nix { };

```

```
$ ldd /nix/store/y7brvyw0ayaz76s1nrwdxxsa1v06ar6s-mathematica-12.1.1/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt5Gui.so.5 
        linux-vdso.so.1 (0x00007ffc86d11000)
        libQt5Core.so.5 => /nix/store/7lcyzi4vxm5gijj8b2mhcbccklcdjz5x-qtbase-5.14.2/lib/libQt5Core.so.5 (0x00007f89e1799000)
        ...
```
However, Mathematica still crashes with the same error.  I've also tried `wrapQtAppsHook` which didn't do anything as far as I can tell and `autoPatchelfHook` which threw an error that `libfluidsynth.so` cannot be found.  For now I gave up because this takes about half an hour to rebuild every time I make a change.
