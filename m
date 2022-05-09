From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] mathematica: simplify the user interface
Date: Mon, 09 May 2022 06:41:53 +0000
Message-ID: <172136.patch.497f00530604@nixpkgs.nixlore.dev>
In-Reply-To: <172136@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136/commits/497f00530604ea37149e467434e1c05476e04af0
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mathematica/10.nix           |  14 +-
 .../science/math/mathematica/11.nix           |  21 +--
 .../science/math/mathematica/9.nix            |  15 +-
 .../science/math/mathematica/default.nix      | 148 ++++++++++++++++++
 .../science/math/mathematica/generic.nix      |  37 ++---
 .../science/math/mathematica/l10ns.nix        | 106 -------------
 .../science/math/mathematica/versions.nix     | 104 ++++++++++++
 pkgs/top-level/all-packages.nix               |  19 ++-
 8 files changed, 297 insertions(+), 167 deletions(-)
 create mode 100644 pkgs/applications/science/math/mathematica/default.nix
 delete mode 100644 pkgs/applications/science/math/mathematica/l10ns.nix
 create mode 100644 pkgs/applications/science/math/mathematica/versions.nix

diff --git a/pkgs/applications/science/math/mathematica/10.nix b/pkgs/applications/science/math/mathematica/10.nix
index 6fed10da18bc..52867a8ee4dd 100644
--- a/pkgs/applications/science/math/mathematica/10.nix
+++ b/pkgs/applications/science/math/mathematica/10.nix
@@ -2,6 +2,7 @@
 , coreutils
 , patchelf
 , requireFile
+, src, version
 , alsa-lib
 , fontconfig
 , freetype
@@ -14,6 +15,7 @@
 , xorg
 , libxml2
 , libuuid
+, ...
 }:
 
 let
@@ -24,20 +26,10 @@ let
       throw "Mathematica requires i686-linux or x86_64 linux";
 in
 stdenv.mkDerivation rec {
-  version = "10.0.2";
+  inherit src version;
 
   pname = "mathematica";
 
-  src = requireFile rec {
-    name = "Mathematica_${version}_LINUX.sh";
-    message = ''
-      This nix expression requires that ${name} is
-      already part of the store. Find the file on your Mathematica CD
-      and add it to the nix store with nix-store --add-fixed sha256 <FILE>.
-    '';
-    sha256 = "1d2yaiaikzcacjamlw64g3xkk81m3pb4vz4an12cv8nb7kb20x9l";
-  };
-
   buildInputs = [
     coreutils
     patchelf
diff --git a/pkgs/applications/science/math/mathematica/11.nix b/pkgs/applications/science/math/mathematica/11.nix
index f6f0046d2725..02bb49902d4a 100644
--- a/pkgs/applications/science/math/mathematica/11.nix
+++ b/pkgs/applications/science/math/mathematica/11.nix
@@ -3,6 +3,10 @@
 , patchelf
 , requireFile
 , callPackage
+, meta
+, name
+, src
+, version
 , alsa-lib
 , dbus
 , fontconfig
@@ -21,18 +25,11 @@
 , lang ? "en"
 , libGL
 , libGLU
+, ...
 }:
 
-let
-  l10n =
-    import ./l10ns.nix {
-      lib = lib;
-      inherit requireFile lang;
-      majorVersion = "11";
-    };
-in
 stdenv.mkDerivation rec {
-  inherit (l10n) version name src;
+  inherit meta name src version;
 
   buildInputs = [
     coreutils
@@ -141,10 +138,4 @@ stdenv.mkDerivation rec {
 
   # we did this in prefixup already
   dontPatchELF = true;
-
-  meta = {
-    description = "Wolfram Mathematica computational software system";
-    homepage = "http://www.wolfram.com/mathematica/";
-    license = lib.licenses.unfree;
-  };
 }
diff --git a/pkgs/applications/science/math/mathematica/9.nix b/pkgs/applications/science/math/mathematica/9.nix
index 90a7ada99504..c8e2fd2573be 100644
--- a/pkgs/applications/science/math/mathematica/9.nix
+++ b/pkgs/applications/science/math/mathematica/9.nix
@@ -1,5 +1,7 @@
 { lib
 , stdenv
+, src
+, version
 , coreutils
 , patchelf
 , requireFile
@@ -13,6 +15,7 @@
 , openssl
 , unixODBC
 , xorg
+, ...
 }:
 
 let
@@ -23,18 +26,8 @@ let
       throw "Mathematica requires i686-linux or x86_64 linux";
 in
 stdenv.mkDerivation rec {
+  inherit src version;
   pname = "mathematica";
-  version = "9.0.0";
-
-  src = requireFile {
-    name = "Mathematica_${version}_LINUX.sh";
-    message = ''
-      This nix expression requires that Mathematica_9.0.0_LINUX.sh is
-      already part of the store. Find the file on your Mathematica CD
-      and add it to the nix store with nix-store --add-fixed sha256 <FILE>.
-    '';
-    sha256 = "106zfaplhwcfdl9rdgs25x83xra9zcny94gb22wncbfxvrsk3a4q";
-  };
 
   buildInputs = [
     coreutils
diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
new file mode 100644
index 000000000000..d27ba74fded9
--- /dev/null
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -0,0 +1,148 @@
+{ addOpenGLRunpath
+, autoPatchelfHook
+, callPackage
+, lib
+, lndir
+, makeWrapper
+, patchelf
+, requireFile
+, runCommand
+, stdenv
+# required packages
+, alsa-lib
+, coreutils
+, cups
+, dbus
+, flite
+, fontconfig
+, freetype
+, gcc
+, gcc-unwrapped
+, glib
+, gmpxx
+, keyutils
+, libGL
+, libGLU
+, libpcap
+, libtins
+, libuuid
+, libxkbcommon
+, libxml2
+, llvmPackages_12
+, matio
+, mpfr
+, ncurses
+, opencv2
+, opencv4
+, openjdk11
+, openssl
+, pciutils
+, tre
+, unixODBC
+, xkeyboard_config
+, xorg
+, zlib
+# settings and optional packages
+, cudaSupport ? false
+, cudatoolkit ? null
+, lang ? "en"
+, version ? null
+}:
+
+let versions = import ./versions.nix { inherit lib requireFile; };
+
+    matching-versions =
+      with lib; sort compareVersions (filter
+        (v: v.lang == lang
+            && (if version == null then true else isMatching v.version version))
+        versions);
+
+    found-version =
+      if matching-versions == []
+      then throw ("No registered Mathematica version found to match"
+                  + " version=${version} and language=${lang}")
+      else lib.head matching-versions;
+
+    drv-name = ./. + "/${lib.versions.major found-version.version}.nix";
+
+    real-drv = if lib.pathExists drv-name then drv-name else ./generic.nix;
+
+    isMatching = v1: v2:
+      let as = lib.versions.splitVersion v1;
+          bs = lib.versions.splitVersion v2;
+          n  = lib.min (lib.length as) (lib.length bs);
+      in lib.take n as == lib.take n bs;
+
+    compareVersions = v1: v2:
+      let a = lib.versions.major v1.version;
+          b = lib.versions.major v2.version;
+      in lib.toInt a > lib.toInt b;
+
+in
+
+import real-drv {
+
+  inherit
+    addOpenGLRunpath
+    autoPatchelfHook
+    callPackage
+    lib
+    lndir
+    makeWrapper
+    patchelf
+    requireFile
+    runCommand
+    stdenv;
+
+  inherit
+    alsa-lib
+    coreutils
+    cups
+    dbus
+    flite
+    fontconfig
+    freetype
+    gcc
+    gcc-unwrapped
+    glib
+    gmpxx
+    keyutils
+    libGL
+    libGLU
+    libpcap
+    libtins
+    libuuid
+    libxkbcommon
+    libxml2
+    llvmPackages_12
+    matio
+    mpfr
+    ncurses
+    opencv2
+    opencv4
+    openjdk11
+    openssl
+    pciutils
+    tre
+    unixODBC
+    xkeyboard_config
+    xorg
+    zlib;
+
+  inherit cudaSupport cudatoolkit;
+
+  inherit (found-version) version lang src;
+
+  name = ("mathematica"
+          + lib.optionalString cudaSupport "-cuda"
+          + "-${found-version.version}"
+          + lib.optionalString (lang != "en") "-${lang}");
+
+  meta = with lib; {
+    description = "Wolfram Mathematica computational software system";
+    homepage = "http://www.wolfram.com/mathematica/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ herberteuler ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
index 1c2a4e67abae..86b766c4bb9d 100644
--- a/pkgs/applications/science/math/mathematica/generic.nix
+++ b/pkgs/applications/science/math/mathematica/generic.nix
@@ -1,12 +1,15 @@
-{ config
-, lib
+{ lib
 , stdenv
 , addOpenGLRunpath
 , autoPatchelfHook
 , lndir
 , makeWrapper
+, meta
+, name
 , requireFile
 , runCommand
+, src
+, version
 , alsa-lib
 , cups
 , dbus
@@ -38,24 +41,20 @@
 , xorg
 , zlib
 , lang ? "en"
-, cudaSupport ? config.cudaSupport or false
+, cudaSupport ? false
 , cudatoolkit ? null
+, ...
 }:
 
-let
-  l10n = import ./l10ns.nix {
-    inherit lib requireFile lang;
-  };
-
-  cudaEnv = runCommand "mathematica-cuda" {} ''
-    mkdir -p $out
-    ${lndir}/bin/lndir ${cudatoolkit} $out
-    ${lndir}/bin/lndir ${cudatoolkit.lib} $out
-    ln -s ${addOpenGLRunpath.driverLink}/lib/libcuda.so $out/lib64
-  '';
+let cudaEnv = runCommand "mathematica-cuda" {} ''
+  mkdir -p $out
+  ${lndir}/bin/lndir ${cudatoolkit} $out
+  ${lndir}/bin/lndir ${cudatoolkit.lib} $out
+  ln -s ${addOpenGLRunpath.driverLink}/lib/libcuda.so $out/lib64
+'';
 
 in stdenv.mkDerivation {
-  inherit (l10n) version name src;
+  inherit meta name src version;
 
   nativeBuildInputs = [
     autoPatchelfHook
@@ -184,12 +183,4 @@ in stdenv.mkDerivation {
 
   # NOTE: Some deps are still not found; ignore for now
   autoPatchelfIgnoreMissingDeps = true;
-
-  meta = with lib; {
-    description = "Wolfram Mathematica computational software system";
-    homepage = "http://www.wolfram.com/mathematica/";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ herberteuler ];
-    platforms = [ "x86_64-linux" ];
-  };
 }
diff --git a/pkgs/applications/science/math/mathematica/l10ns.nix b/pkgs/applications/science/math/mathematica/l10ns.nix
deleted file mode 100644
index 60841eaa3ee2..000000000000
--- a/pkgs/applications/science/math/mathematica/l10ns.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{ lib
-, requireFile
-, lang
-, majorVersion ? null
-}:
-
-let allVersions = with lib; flip map
-  # N.B. Versions in this list should be ordered from newest to oldest.
-  [
-    {
-      version = "13.0.1";
-      lang = "en";
-      language = "English";
-      sha256 = "3672a920c1b4af1afd480733f6d67665baf8258757dfe59a6ed6d7440cf26dba";
-      installer = "Mathematica_13.0.1_BNDL_LINUX.sh";
-    }
-    {
-      version = "13.0.0";
-      lang = "en";
-      language = "English";
-      sha256 = "15bbad39a5995031325d1d178f63b00e71706d3ec9001eba6d1681fbc991d3e1";
-      installer = "Mathematica_13.0.0_BNDL_LINUX.sh";
-    }
-    {
-      version = "12.3.1";
-      lang = "en";
-      language = "English";
-      sha256 = "51b9cab12fd91b009ea7ad4968a2c8a59e94dc55d2e6cc1d712acd5ba2c4d509";
-      installer = "Mathematica_12.3.1_LINUX.sh";
-    }
-    {
-      version = "12.3.0";
-      lang = "en";
-      language = "English";
-      sha256 = "045df045f6e796ded59f64eb2e0f1949ac88dcba1d5b6e05fb53ea0a4aed7215";
-      installer = "Mathematica_12.3.0_LINUX.sh";
-    }
-    {
-      version = "12.2.0";
-      lang = "en";
-      language = "English";
-      sha256 = "3b6676a203c6adb7e9c418a5484b037974287b5be09c64e7dfea74ddc0e400d7";
-      installer = "Mathematica_12.2.0_LINUX.sh";
-    }
-    {
-      version = "12.1.1";
-      lang = "en";
-      language = "English";
-      sha256 = "02mk8gmv8idnakva1nc7r7mx8ld02lk7jgsj1zbn962aps3bhixd";
-      installer = "Mathematica_12.1.1_LINUX.sh";
-    }
-    {
-      version = "12.1.0";
-      lang = "en";
-      language = "English";
-      sha256 = "15m9l20jvkxh5w6mbp81ys7mx2lx5j8acw5gz0il89lklclgb8z7";
-      installer = "Mathematica_12.1.0_LINUX.sh";
-    }
-    {
-      version = "12.0.0";
-      lang = "en";
-      language = "English";
-      sha256 = "b9fb71e1afcc1d72c200196ffa434512d208fa2920e207878433f504e58ae9d7";
-      installer = "Mathematica_12.0.0_LINUX.sh";
-    }
-    {
-      version = "11.3.0";
-      lang = "en";
-      language = "English";
-      sha256 = "0fcfe208c1eac8448e7be3af0bdb84370b17bd9c5d066c013928c8ee95aed10e";
-      installer = "Mathematica_11.3.0_LINUX.sh";
-    }
-    {
-      version = "11.2.0";
-      lang = "ja";
-      language = "Japanese";
-      sha256 = "916392edd32bed8622238df435dd8e86426bb043038a3336f30df10d819b49b1";
-      installer = "Mathematica_11.2.0_ja_LINUX.sh";
-    }
-  ]
-  ({ version, lang, language, sha256, installer }: {
-    inherit version lang;
-    name = "mathematica-${version}" + optionalString (lang != "en") "-${lang}";
-    src = requireFile {
-      name = installer;
-      message = ''
-        This nix expression requires that ${installer} is
-        already part of the store. Find the file on your Mathematica CD
-        and add it to the nix store with nix-store --add-fixed sha256 <FILE>.
-      '';
-      inherit sha256;
-    };
-  });
-minVersion =
-  with lib;
-  if majorVersion == null
-  then elemAt (builtins.splitVersion (elemAt allVersions 0).version) 0
-  else majorVersion;
-maxVersion = toString (1 + builtins.fromJSON minVersion);
-in
-with lib;
-findFirst (l: (l.lang == lang
-               && l.version >= minVersion
-               && l.version < maxVersion))
-          (throw "Version ${minVersion} in language ${lang} not supported")
-          allVersions
diff --git a/pkgs/applications/science/math/mathematica/versions.nix b/pkgs/applications/science/math/mathematica/versions.nix
new file mode 100644
index 000000000000..7995d33e6980
--- /dev/null
+++ b/pkgs/applications/science/math/mathematica/versions.nix
@@ -0,0 +1,104 @@
+{ lib, requireFile }:
+
+with lib;
+let versions = [
+  {
+    version = "13.0.1";
+    lang = "en";
+    language = "English";
+    sha256 = "3672a920c1b4af1afd480733f6d67665baf8258757dfe59a6ed6d7440cf26dba";
+    installer = "Mathematica_13.0.1_BNDL_LINUX.sh";
+  }
+  {
+    version = "13.0.0";
+    lang = "en";
+    language = "English";
+    sha256 = "15bbad39a5995031325d1d178f63b00e71706d3ec9001eba6d1681fbc991d3e1";
+    installer = "Mathematica_13.0.0_BNDL_LINUX.sh";
+  }
+  {
+    version = "12.3.1";
+    lang = "en";
+    language = "English";
+    sha256 = "51b9cab12fd91b009ea7ad4968a2c8a59e94dc55d2e6cc1d712acd5ba2c4d509";
+    installer = "Mathematica_12.3.1_LINUX.sh";
+  }
+  {
+    version = "12.3.0";
+    lang = "en";
+    language = "English";
+    sha256 = "045df045f6e796ded59f64eb2e0f1949ac88dcba1d5b6e05fb53ea0a4aed7215";
+    installer = "Mathematica_12.3.0_LINUX.sh";
+  }
+  {
+    version = "12.2.0";
+    lang = "en";
+    language = "English";
+    sha256 = "3b6676a203c6adb7e9c418a5484b037974287b5be09c64e7dfea74ddc0e400d7";
+    installer = "Mathematica_12.2.0_LINUX.sh";
+  }
+  {
+    version = "12.1.1";
+    lang = "en";
+    language = "English";
+    sha256 = "02mk8gmv8idnakva1nc7r7mx8ld02lk7jgsj1zbn962aps3bhixd";
+    installer = "Mathematica_12.1.1_LINUX.sh";
+  }
+  {
+    version = "12.1.0";
+    lang = "en";
+    language = "English";
+    sha256 = "15m9l20jvkxh5w6mbp81ys7mx2lx5j8acw5gz0il89lklclgb8z7";
+    installer = "Mathematica_12.1.0_LINUX.sh";
+  }
+  {
+    version = "12.0.0";
+    lang = "en";
+    language = "English";
+    sha256 = "b9fb71e1afcc1d72c200196ffa434512d208fa2920e207878433f504e58ae9d7";
+    installer = "Mathematica_12.0.0_LINUX.sh";
+  }
+  {
+    version = "11.3.0";
+    lang = "en";
+    language = "English";
+    sha256 = "0fcfe208c1eac8448e7be3af0bdb84370b17bd9c5d066c013928c8ee95aed10e";
+    installer = "Mathematica_11.3.0_LINUX.sh";
+  }
+  {
+    version = "11.2.0";
+    lang = "ja";
+    language = "Japanese";
+    sha256 = "916392edd32bed8622238df435dd8e86426bb043038a3336f30df10d819b49b1";
+    installer = "Mathematica_11.2.0_ja_LINUX.sh";
+  }
+  {
+    version = "9.0.0";
+    lang = "en";
+    language = "English";
+    sha256 = "106zfaplhwcfdl9rdgs25x83xra9zcny94gb22wncbfxvrsk3a4q";
+    installer = "Mathematica_9.0.0_LINUX.sh";
+  }
+  {
+    version = "10.0.2";
+    lang = "en";
+    language = "English";
+    sha256 = "1d2yaiaikzcacjamlw64g3xkk81m3pb4vz4an12cv8nb7kb20x9l";
+    installer = "Mathematica_10.0.2_LINUX.sh";
+  }
+];
+
+in
+
+flip map versions ({ version, lang, language, sha256, installer }: {
+  inherit version lang;
+  src = requireFile {
+    name = installer;
+    message = ''
+      This nix expression requires that ${installer} is
+      already part of the store. Find the file on your Mathematica CD
+      and add it to the nix store with nix-store --add-fixed sha256 <FILE>.
+    '';
+    inherit sha256;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0e393341b11..080a651370f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32926,7 +32926,24 @@ with pkgs;
   magma = callPackage ../development/libraries/science/math/magma { };
   clmagma = callPackage ../development/libraries/science/math/clmagma { };
 
-  mathematica = callPackage ../applications/science/math/mathematica/generic.nix { };
+  mathematica = callPackage ../applications/science/math/mathematica { };
+
+  mathematica-cuda = callPackage ../applications/science/math/mathematica {
+    cudaSupport = true;
+    cudatoolkit = cudatoolkit;
+  };
+
+  mathematica9 = callPackage ../applications/science/math/mathematica {
+    version = "9";
+  };
+
+  mathematica10 = callPackage ../applications/science/math/mathematica {
+    version = "10";
+  };
+
+  mathematica11 = callPackage ../applications/science/math/mathematica {
+    version = "11";
+  };
 
   metis = callPackage ../development/libraries/science/math/metis {};
 
