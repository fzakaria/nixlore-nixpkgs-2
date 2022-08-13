From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] serenity: package libraries
Date: Sat, 13 Aug 2022 19:36:49 +0000
Message-ID: <186484.patch.4a9aded5d892@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484/commits/4a9aded5d89223a49f5000d72718a7509bf84941
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bintools-wrapper/default.nix              |   8 ++
 pkgs/os-specific/serenity/common.nix          |  29 -----
 pkgs/os-specific/serenity/default.nix         | 122 ++++++++++++++++++
 pkgs/os-specific/serenity/gen-libraries.py    |  64 +++++++++
 pkgs/os-specific/serenity/libc.nix            | 105 ---------------
 pkgs/os-specific/serenity/libraries.nix       |  75 +++++++++++
 pkgs/os-specific/serenity/rootfs.nix          | 104 +++++++++++++++
 pkgs/top-level/all-packages.nix               |   8 +-
 8 files changed, 377 insertions(+), 138 deletions(-)
 delete mode 100644 pkgs/os-specific/serenity/common.nix
 create mode 100644 pkgs/os-specific/serenity/default.nix
 create mode 100755 pkgs/os-specific/serenity/gen-libraries.py
 delete mode 100644 pkgs/os-specific/serenity/libc.nix
 create mode 100644 pkgs/os-specific/serenity/libraries.nix
 create mode 100644 pkgs/os-specific/serenity/rootfs.nix

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 4780d955c610..6a02d163992f 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -10,6 +10,7 @@
 , stdenvNoCC
 , bintools ? null, libc ? null, coreutils ? null, shell ? stdenvNoCC.shell, gnugrep ? null
 , netbsd ? null, netbsdCross ? null
+, serenity ? null, serenityCross ? null
 , sharedLibraryLoader ?
   if libc == null then
     null
@@ -20,6 +21,13 @@
       targetPackages.netbsdCross.ld_elf_so
     else
       null
+  else if stdenvNoCC.targetPlatform.isSerenity then
+    if !(targetPackages ? serenityCross) then
+      serenity.DynamicLoader
+    else if libc != targetPackages.serenityCross.serenity-headers then
+      targetPackages.serenityCross.DynamicLoader
+    else
+      null
   else
     lib.getLib libc
 , nativeTools, noLibc ? false, nativeLibc, nativePrefix ? ""
diff --git a/pkgs/os-specific/serenity/common.nix b/pkgs/os-specific/serenity/common.nix
deleted file mode 100644
index e1b411db348b..000000000000
--- a/pkgs/os-specific/serenity/common.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, stdenvNoCC
-, buildPackages
-}:
-
-rec {
-  rev = "4d87072201efc4ef9086588255fbb1bb993872ab";
-
-  version = "unstable-2023-04-03";
-
-  # Fetch Serenity source and patch shebangs
-  src = buildPackages.stdenvNoCC.mkDerivation {
-    pname = "serenity-src";
-    inherit version;
-
-    src = buildPackages.fetchFromGitHub {
-      owner = "SerenityOS";
-      repo = "serenity";
-      sha256 = "Yb3j/eiGfARLFh1LFySnAFN/Z0xis6erphsLZLyUw9o=";
-      inherit rev;
-    };
-
-    installPhase = ''
-      cp -r . $out
-    '';
-
-    dontPatchELF = true;
-  };
-}
diff --git a/pkgs/os-specific/serenity/default.nix b/pkgs/os-specific/serenity/default.nix
new file mode 100644
index 000000000000..8eb069e2619c
--- /dev/null
+++ b/pkgs/os-specific/serenity/default.nix
@@ -0,0 +1,122 @@
+{ lib
+, stdenv
+, stdenvNoCC
+, runCommand
+, callPackage
+, buildPackages
+, pkgsBuildBuild
+, patchelf
+}:
+let
+  rev = "4d87072201efc4ef9086588255fbb1bb993872ab";
+
+  version = "unstable-2023-04-03";
+
+  # Fetch Serenity source and patch shebangs
+  src = buildPackages.stdenvNoCC.mkDerivation {
+    pname = "serenity-src";
+    inherit version;
+
+    src = buildPackages.fetchFromGitHub {
+      owner = "SerenityOS";
+      repo = "serenity";
+      sha256 = "Yb3j/eiGfARLFh1LFySnAFN/Z0xis6erphsLZLyUw9o=";
+      inherit rev;
+    };
+
+    installPhase = ''
+      cp -r . $out
+    '';
+
+    dontPatchELF = true;
+  };
+
+  rootfs = callPackage ./rootfs.nix { inherit stdenv src version; };
+
+  mkLibrary = pname: deps:
+    stdenvNoCC.mkDerivation {
+      inherit pname version;
+
+      # FIXME: rpath is not rewritten to use dependency derivations
+      buildInputs = builtins.attrValues deps;
+
+      dontUnpack = true;
+      installPhase = ''
+        mkdir -p $out/lib $out/include
+        find ${rootfs}/lib \
+          -iname '${pname}.*' \
+          -exec cp {} $out/lib \;
+
+        includes="${rootfs}/include/${pname}"
+        if [ -d $includes ] ; then
+          cp -r $includes $out/include
+        fi
+      '';
+
+      meta = with lib; {
+        description = "${pname}. A library for SerenityOS";
+        homepage = "https://serenityos.org";
+        license = licenses.bsd2;
+        maintainers = with maintainers; [ emilytrau ];
+        platforms = platforms.serenity;
+      };
+    };
+
+  libraries =
+    let
+      generatedDeps = import ./libraries.nix { inherit libraries; };
+    in
+    lib.mapAttrs mkLibrary generatedDeps;
+
+  overrides = super: {
+    LibC = super.LibC.overrideAttrs (old: rec {
+      installPhase = ''
+        mkdir -p $out/lib
+        cp ${rootfs}/lib/{crt*,libc.*,libdl.*,libm.*,libpthread.*,libssp.*} $out/lib
+        cp -r ${serenity-headers}/include $out/include
+      '';
+
+      meta = old.meta // {
+        description = "Compatible C Library for SerenityOS";
+      };
+    });
+  };
+
+  DynamicLoader = stdenvNoCC.mkDerivation {
+    pname = "DynamicLoader";
+    inherit version;
+
+    dontUnpack = true;
+    installPhase = ''
+      mkdir -p $out/lib
+      cp -r ${rootfs}/lib/Loader.* $out/lib
+    '';
+
+    meta = with lib; {
+      description = "Dynamic loader for SerenityOS";
+      homepage = "https://serenityos.org";
+      license = licenses.bsd2;
+      maintainers = with maintainers; [ emilytrau ];
+      platforms = platforms.serenity;
+    };
+  };
+
+  serenity-headers = runCommand "serenity-headers" {}
+    ''
+      cd ${src}
+      FILES=$(find \
+              AK \
+              Kernel/API \
+              Kernel/Arch \
+              Userland/Libraries/LibC \
+              -name '*.h' -print)
+      for header in $FILES; do
+        target=$(echo "$header" | sed -e "s|Userland/Libraries/LibC||")
+        mkdir -p "$(dirname "$out/include/$target")"
+        cp "$header" "$out/include/$target"
+      done
+    '';
+in
+libraries // overrides libraries // {
+  inherit DynamicLoader rootfs serenity-headers;
+}
diff --git a/pkgs/os-specific/serenity/gen-libraries.py b/pkgs/os-specific/serenity/gen-libraries.py
new file mode 100755
index 000000000000..4c5d5cd48003
--- /dev/null
+++ b/pkgs/os-specific/serenity/gen-libraries.py
@@ -0,0 +1,64 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p python3 patchelf
+
+from pathlib import Path
+import subprocess
+import sys
+
+dist_path = Path(sys.argv[1])
+
+# Use directories in include/ as a proxy for the list of SerenityOS libraries
+library_names = [x.name for x in dist_path.glob("include/Lib*")]
+# Special cases that don't have folders in include directory
+library_names += ["LibC", "LibSystem"]
+library_names.sort()
+
+libs = list(dist_path.glob("lib/*"))
+
+# Map library name to build artifact (ex. LibABC -> libabc.so)
+name_to_path = {}
+path_stem_to_name = {}
+for name in library_names:
+    found = False
+    for l in libs:
+        if name.lower() == l.stem.lower():
+            name_to_path[name] = l
+            path_stem_to_name[l.stem] = name
+            found = True
+            break
+    if not found:
+        print(f"ERROR: library for {name} not found")
+        exit(1)
+
+# Get dependencies for each library
+name_to_deps = {}
+for name in library_names:
+    lib = name_to_path[name]
+    deps = []
+    if lib.suffixes[0] == ".so":
+        dependencies = subprocess.run(
+            ["patchelf", lib.absolute(), "--print-needed"],
+            capture_output=True,
+            check=True,
+            encoding="utf8",
+        )
+        for d in dependencies.stdout.strip().splitlines():
+            dep_stem = d.split(".", maxsplit=1)[0]
+            deps.append(path_stem_to_name[dep_stem])
+    deps.sort()
+    name_to_deps[name] = deps
+
+# Output
+name_length = len(max(library_names, key=len))
+print("# This file is generated by gen-libraries.py.")
+print("# Do not edit!")
+print("{ libraries }: with libraries;")
+print("{")
+for name in library_names:
+    deps = name_to_deps[name]
+    if len(deps) > 0:
+        deps_str = f'{{ inherit {" ".join(deps)}; }};'
+    else:
+        deps_str = "{};"
+    print(f"  {name.ljust(name_length)} = {deps_str}")
+print("}")
diff --git a/pkgs/os-specific/serenity/libc.nix b/pkgs/os-specific/serenity/libc.nix
deleted file mode 100644
index 055869bb6280..000000000000
--- a/pkgs/os-specific/serenity/libc.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{ lib
-, stdenv
-, callPackage
-, runCommand
-, pkgsBuildBuild
-, buildPackages
-}:
-
-let
-  inherit (callPackage ./common.nix { }) src version;
-
-  cpuArch = stdenv.targetPlatform.parsed.cpu.name;
-in
-stdenv.mkDerivation rec {
-  inherit src version;
-  pname = "serenitylibc";
-
-  postPatch = ''
-    substituteInPlace Toolchain/CMake/GNUToolchain.txt.in \
-      --replace "gcc-ar" "ar" \
-      --replace "gcc-nm" "nm" \
-      --replace "gcc-ranlib" "ranlib"
-    echo "" > Userland/Libraries/LibC/stubs.cpp
-    echo "" > Tests/LibELF/CMakeLists.txt
-  '';
-
-  depsBuildBuild =
-    [
-      buildPackages.stdenv.cc
-      pkgsBuildBuild.cmake
-      pkgsBuildBuild.ninja
-    ]
-    ++ lib.optional stdenv.buildPlatform.isLinux buildPackages.libxcrypt;
-
-  # The default cmake configure phase sets CMAKE_INSTALL_* flags that interfere
-  # with expected paths
-  dontUseCmakeConfigure = true;
-  configurePhase = ''
-    runHook preConfigure
-
-    mkdir -p Toolchain/Local
-    ln -s ${stdenv.cc} Toolchain/Local/${cpuArch}
-
-    cmake -S Meta/CMake/Superbuild -B Build/superbuild-${cpuArch} -GNinja \
-      -DCMAKE_C_COMPILER=gcc \
-      -DCMAKE_CXX_COMPILER=g++ \
-      -DSERENITY_ARCH=${cpuArch} \
-      -DSERENITY_TOOLCHAIN=GNU \
-      -DENABLE_TIME_ZONE_DATABASE_DOWNLOAD=OFF \
-      -DENABLE_UNICODE_DATABASE_DOWNLOAD=OFF \
-      -DENABLE_PCI_IDS_DOWNLOAD=OFF \
-      -DENABLE_USB_IDS_DOWNLOAD=OFF \
-      -DENABLE_PNP_IDS_DOWNLOAD=OFF \
-      -DENABLE_CACERT_DOWNLOAD=OFF
-
-    runHook postConfigure
-  '';
-
-  ninjaFlagsArray = [ "-CBuild/superbuild-${cpuArch}" ];
-  enableParallelBuilding = true;
-
-  # Build system uses --sysroot=Build/<arch>/Root to specify location of crt
-  # libraries but the flag is unsupported in nixpkgs's ld-wrapper. Use -B as
-  # a workaround
-  preBuild = ''
-    export NIX_CFLAGS_COMPILE+=" -B$(pwd)/Build/${cpuArch}/Root/usr/lib/"
-  '';
-  hardeningDisable = [ "fortify" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/lib
-    cp Build/${cpuArch}/Root/usr/lib/{crt*,libc.*,libdl.*,libm.*,libpthread.*,libssp.*,libsystem.*,Loader.*} $out/lib
-    cp -r ${passthru.headers}/include $out/include
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    headers = runCommand "serenity-headers" {}
-      ''
-        cd ${src}
-        FILES=$(find \
-                AK \
-                Kernel/API \
-                Kernel/Arch \
-                Userland/Libraries/LibC \
-                -name '*.h' -print)
-        for header in $FILES; do
-          target=$(echo "$header" | sed -e "s|Userland/Libraries/LibC||")
-          mkdir -p "$(dirname "$out/include/$target")"
-          cp "$header" "$out/include/$target"
-        done
-      '';
-  };
-
-  meta = with lib; {
-    description = "Compatible C Library for SerenityOS";
-    homepage = "https://serenityos.org";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ emilytrau ];
-    platforms = platforms.serenity;
-  };
-}
diff --git a/pkgs/os-specific/serenity/libraries.nix b/pkgs/os-specific/serenity/libraries.nix
new file mode 100644
index 000000000000..dece557d47fa
--- /dev/null
+++ b/pkgs/os-specific/serenity/libraries.nix
@@ -0,0 +1,75 @@
+# This file is generated by gen-libraries.py.
+# Do not edit!
+{ libraries }: with libraries;
+{
+  LibArchive                = { inherit LibC LibCore; };
+  LibAudio                  = { inherit LibC LibCore LibIPC LibThreading LibUnicode; };
+  LibC                      = { inherit LibSystem; };
+  LibCMake                  = { inherit LibC LibSyntax; };
+  LibCards                  = { inherit LibC LibConfig LibCore LibGUI LibGfx; };
+  LibChess                  = { inherit LibC LibCore; };
+  LibCodeComprehension      = { inherit LibC; };
+  LibCompress               = { inherit LibC LibCore LibCrypto; };
+  LibConfig                 = { inherit LibC LibCore LibIPC; };
+  LibCore                   = { inherit LibC LibCrypt LibSystem; };
+  LibCoredump               = { inherit LibC LibCompress LibCore LibDebug LibFileSystem; };
+  LibCpp                    = { inherit LibC LibDiff LibSyntax; };
+  LibCppComprehension       = { inherit LibC LibCodeComprehension; };
+  LibCrypt                  = { inherit LibC; };
+  LibCrypto                 = { inherit LibC LibCore; };
+  LibDNS                    = { inherit LibC LibCore LibIPC; };
+  LibDSP                    = { inherit LibC LibCore; };
+  LibDebug                  = { inherit LibC LibCore LibFileSystem LibRegex; };
+  LibDesktop                = { inherit LibC LibCore LibGUI LibGfx LibIPC; };
+  LibDeviceTree             = { inherit LibC LibCore; };
+  LibDiff                   = { inherit LibC; };
+  LibEDID                   = { inherit LibC; };
+  LibFileSystem             = { inherit LibC LibCore; };
+  LibFileSystemAccessClient = { inherit LibC LibCore LibFileSystem LibIPC; };
+  LibGL                     = { inherit LibC LibCore LibGLSL LibGPU LibGfx; };
+  LibGLSL                   = { inherit LibC LibGPU; };
+  LibGPU                    = { inherit LibC LibCore; };
+  LibGUI                    = { inherit LibC LibConfig LibCore LibFileSystem LibGfx LibIPC LibRegex LibSyntax LibThreading LibUnicode; };
+  LibGemini                 = { inherit LibC LibCore LibTLS; };
+  LibGfx                    = { inherit LibC LibCompress LibCore LibCrypto LibFileSystem LibIPC LibTextCodec LibUnicode; };
+  LibHTTP                   = { inherit LibC LibCompress LibCore LibTLS; };
+  LibIDL                    = { inherit LibC LibCore LibFileSystem; };
+  LibIMAP                   = { inherit LibC LibCore LibCrypto LibTLS; };
+  LibIPC                    = { inherit LibC LibCore; };
+  LibImageDecoderClient     = { inherit LibC LibCore LibGfx LibIPC; };
+  LibJS                     = { inherit LibC LibCore LibCrypto LibFileSystem LibLocale LibRegex LibSyntax LibUnicode; };
+  LibKeyboard               = { inherit LibC LibCore; };
+  LibLanguageServer         = { inherit LibC LibCodeComprehension LibCore; };
+  LibLine                   = { inherit LibC LibCore; };
+  LibLocale                 = { inherit LibC LibCore LibUnicode; };
+  LibMain                   = {};
+  LibManual                 = { inherit LibC LibCore LibFileSystem; };
+  LibMarkdown               = { inherit LibC LibJS LibRegex; };
+  LibPCIDB                  = { inherit LibC; };
+  LibPDF                    = { inherit LibC LibCompress LibCore LibCrypto LibGfx LibIPC LibTextCodec; };
+  LibPartition              = { inherit LibC LibCore; };
+  LibProtocol               = { inherit LibC LibCore LibIPC; };
+  LibRegex                  = { inherit LibC LibCore LibUnicode; };
+  LibSQL                    = { inherit LibC LibCore LibFileSystem LibIPC LibRegex LibSyntax; };
+  LibShell                  = { inherit LibC LibCodeComprehension LibCore LibFileSystem LibLine LibRegex LibSyntax; };
+  LibShellComprehension     = { inherit LibC LibCodeComprehension; };
+  LibSoftGPU                = { inherit LibC LibCore LibGfx; };
+  LibSymbolication          = { inherit LibC LibCore LibDebug LibFileSystem; };
+  LibSyntax                 = { inherit LibC; };
+  LibSystem                 = {};
+  LibTLS                    = { inherit LibC LibCore LibCrypto; };
+  LibTest                   = { inherit LibC; };
+  LibTextCodec              = { inherit LibC; };
+  LibThreading              = { inherit LibC LibCore; };
+  LibUSBDB                  = { inherit LibC; };
+  LibUnicode                = { inherit LibC LibCore; };
+  LibVT                     = { inherit LibC LibConfig LibCore LibDesktop LibGUI LibGfx; };
+  LibVideo                  = { inherit LibAudio LibC LibCore LibGfx LibIPC; };
+  LibVirtGPU                = { inherit LibC LibCore; };
+  LibWasm                   = { inherit LibC LibCore LibJS; };
+  LibWeb                    = { inherit LibC LibCore LibCrypto LibGL LibGUI LibGemini LibGfx LibHTTP LibIDL LibIPC LibJS LibLocale LibMarkdown LibRegex LibSoftGPU LibSyntax LibTextCodec LibUnicode LibWasm LibXML; };
+  LibWebSocket              = { inherit LibC LibCore LibCrypto LibTLS; };
+  LibWebView                = { inherit LibC LibCore LibFileSystemAccessClient LibGUI LibGfx LibIPC LibProtocol LibWeb; };
+  LibX86                    = { inherit LibC; };
+  LibXML                    = { inherit LibC; };
+}
diff --git a/pkgs/os-specific/serenity/rootfs.nix b/pkgs/os-specific/serenity/rootfs.nix
new file mode 100644
index 000000000000..c0020a5fb122
--- /dev/null
+++ b/pkgs/os-specific/serenity/rootfs.nix
@@ -0,0 +1,104 @@
+{ lib
+, stdenv
+, callPackage
+, runCommand
+, pkgsBuildBuild
+, buildPackages
+, src
+, version
+}:
+
+let
+  cpuArch = stdenv.targetPlatform.parsed.cpu.name;
+in
+stdenv.mkDerivation rec {
+  inherit src version;
+  pname = "serenity-rootfs";
+
+  postPatch = ''
+    substituteInPlace Toolchain/CMake/GNUToolchain.txt.in \
+      --replace "gcc-ar" "ar" \
+      --replace "gcc-nm" "nm" \
+      --replace "gcc-ranlib" "ranlib"
+    echo "" > Userland/Libraries/LibC/stubs.cpp
+    echo "" > Tests/LibELF/CMakeLists.txt
+  '';
+
+  depsBuildBuild =
+    [
+      buildPackages.stdenv.cc
+      pkgsBuildBuild.cmake
+      pkgsBuildBuild.ninja
+    ]
+    ++ lib.optional stdenv.buildPlatform.isLinux buildPackages.libxcrypt;
+
+  # The default cmake configure phase sets CMAKE_INSTALL_* flags that interfere
+  # with expected paths
+  dontUseCmakeConfigure = true;
+  configurePhase = ''
+    runHook preConfigure
+
+    mkdir -p Toolchain/Local
+    ln -s ${stdenv.cc} Toolchain/Local/${cpuArch}
+
+    cmake -S Meta/CMake/Superbuild -B Build/superbuild-${cpuArch} -GNinja \
+      -DCMAKE_C_COMPILER=gcc \
+      -DCMAKE_CXX_COMPILER=g++ \
+      -DSERENITY_ARCH=${cpuArch} \
+      -DSERENITY_TOOLCHAIN=GNU \
+      -DENABLE_TIME_ZONE_DATABASE_DOWNLOAD=OFF \
+      -DENABLE_UNICODE_DATABASE_DOWNLOAD=OFF \
+      -DENABLE_PCI_IDS_DOWNLOAD=OFF \
+      -DENABLE_USB_IDS_DOWNLOAD=OFF \
+      -DENABLE_PNP_IDS_DOWNLOAD=OFF \
+      -DENABLE_CACERT_DOWNLOAD=OFF
+
+    runHook postConfigure
+  '';
+
+  ninjaFlagsArray = [ "-CBuild/superbuild-${cpuArch}" ];
+  enableParallelBuilding = true;
+
+  # Build system uses --sysroot=Build/<arch>/Root to specify location of crt
+  # libraries but the flag is unsupported in nixpkgs's ld-wrapper. Use -B as
+  # a workaround
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE+=" -B$(pwd)/Build/${cpuArch}/Root/usr/lib/"
+  '';
+  hardeningDisable = [ "fortify" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -r Build/${cpuArch}/Root/usr/{lib,include} $out
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    headers = runCommand "serenity-headers" {}
+      ''
+        cd ${src}
+        FILES=$(find \
+                AK \
+                Kernel/API \
+                Kernel/Arch \
+                Userland/Libraries/LibC \
+                -name '*.h' -print)
+        for header in $FILES; do
+          target=$(echo "$header" | sed -e "s|Userland/Libraries/LibC||")
+          mkdir -p "$(dirname "$out/include/$target")"
+          cp "$header" "$out/include/$target"
+        done
+      '';
+  };
+
+  meta = with lib; {
+    description = "Graphical Unix-like operating system for desktop computers";
+    homepage = "https://serenityos.org";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = platforms.serenity;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 007977cb1150..47ee2205de45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20976,7 +20976,7 @@ with pkgs;
     inherit (stdenv.targetPlatform) libc;
   in     if libc == "msvcrt" then targetPackages.windows.mingw_w64_headers or windows.mingw_w64_headers
     else if libc == "nblibc" then targetPackages.netbsdCross.headers or netbsdCross.headers
-    else if libc == "serenity" then targetPackages.serenitylibcCross.headers or serenitylibcCross.headers
+    else if libc == "serenity" then targetPackages.serenityCross.serenity-headers or serenityCross.serenity-headers
     else if libc == "libSystem" && stdenv.targetPlatform.isAarch64 then targetPackages.darwin.LibsystemCross or darwin.LibsystemCross
     else null;
 
@@ -20996,7 +20996,7 @@ with pkgs;
     else if name == "newlib-nano" then targetPackages.newlib-nanoCross or newlib-nanoCross
     else if name == "musl" then targetPackages.muslCross or muslCross
     else if name == "msvcrt" then targetPackages.windows.mingw_w64 or windows.mingw_w64
-    else if name == "serenity" then targetPackages.serenitylibcCross or serenitylibcCross
+    else if name == "serenity" then targetPackages.serenityCross.LibC or serenityCross.LibC
     else if name == "libSystem" then
       if stdenv.targetPlatform.useiOSPrebuilt
       then targetPackages.darwin.iosSdkPkgs.libraries or darwin.iosSdkPkgs.libraries
@@ -40879,8 +40879,8 @@ with pkgs;
     stdenv = crossLibcStdenv;
   };
 
-  serenitylibc = callPackage ../os-specific/serenity/libc.nix { };
-  serenitylibcCross = callPackage ../os-specific/serenity/libc.nix {
+  serenity = callPackage ../os-specific/serenity { };
+  serenityCross = callPackage ../os-specific/serenity {
     stdenv = crossLibcStdenv;
   };
 
