From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] dotnetCorePackages.sdk: init at 6.0.108
Date: Thu, 08 Sep 2022 13:05:48 +0000
Message-ID: <190330.patch.2dc18eed9a4a@nixpkgs.nixlore.dev>
In-Reply-To: <190330@nixpkgs.nixlore.dev>
References: <190330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190330/commits/2dc18eed9a4affa3e25bc40aec6e1fc438d3d8f1
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dotnet/build-dotnet.nix         |  65 ++---
 pkgs/development/compilers/dotnet/default.nix |   2 +
 .../sdk/0001-make-tarball-deterministic.patch |  57 ++++
 .../compilers/dotnet/sdk/common.nix           |  43 +++
 .../compilers/dotnet/sdk/default.nix          | 272 ++++++++++++++++++
 5 files changed, 391 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/development/compilers/dotnet/sdk/0001-make-tarball-deterministic.patch
 create mode 100644 pkgs/development/compilers/dotnet/sdk/common.nix
 create mode 100644 pkgs/development/compilers/dotnet/sdk/default.nix

diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
index 60513762cc8c..69d96fff337f 100644
--- a/pkgs/development/compilers/dotnet/build-dotnet.nix
+++ b/pkgs/development/compilers/dotnet/build-dotnet.nix
@@ -41,12 +41,6 @@ let
     runtime = ".NET Runtime ${version}";
     sdk = ".NET SDK ${version}";
   };
-
-  packageDeps = mkNugetDeps {
-    name = "${pname}-${version}-deps";
-    nugetDeps = packages;
-  };
-
 in
 stdenv.mkDerivation (finalAttrs: rec {
   inherit pname version;
@@ -85,11 +79,6 @@ stdenv.mkDerivation (finalAttrs: rec {
     runHook postInstall
   '';
 
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/dotnet --info
-  '';
-
   # Tell autoPatchelf about runtime dependencies.
   # (postFixup phase is run before autoPatchelfHook.)
   postFixup = lib.optionalString stdenv.isLinux ''
@@ -109,19 +98,25 @@ stdenv.mkDerivation (finalAttrs: rec {
       $out/packs/Microsoft.NETCore.App.Host.linux-x64/*/runtimes/linux-x64/native/singlefilehost
   '';
 
-  setupHook = writeText "dotnet-setup-hook" ''
-    if [ ! -w "$HOME" ]; then
-      export HOME=$(mktemp -d) # Dotnet expects a writable home directory for its configuration files
-    fi
-
-    export DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1 # Dont try to expand NuGetFallbackFolder to disk
-    export DOTNET_NOLOGO=1 # Disables the welcome message
-    export DOTNET_CLI_TELEMETRY_OPTOUT=1
-  '';
+  meta = with lib; {
+    description = builtins.getAttr type descriptions;
+    homepage = "https://dotnet.github.io/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kuznero mdarocha ];
+    mainProgram = "dotnet";
+    platforms = attrNames srcs;
+  };
+} // import ./sdk/common.nix {
+  inherit stdenv writeText testers runCommand;
+  inherit (finalAttrs) finalPackage;
 
-  passthru = rec {
+  passthru = {
     inherit icu;
-    packages = packageDeps;
+
+    packages = mkNugetDeps {
+      name = "${pname}-${version}-deps";
+      nugetDeps = packages;
+    };
 
     updateScript =
       if type != "sdk" then
@@ -140,31 +135,5 @@ stdenv.mkDerivation (finalAttrs: rec {
         pushd pkgs/development/compilers/dotnet
         exec ${./update.sh} "${majorVersion}"
       '';
-
-    tests = {
-      version = testers.testVersion {
-        package = finalAttrs.finalPackage;
-      };
-
-      smoke-test = runCommand "dotnet-sdk-smoke-test" {
-        nativeBuildInputs = [ finalAttrs.finalPackage ];
-      } ''
-        HOME=$(pwd)/fake-home
-        dotnet new console
-        dotnet build
-        output="$(dotnet run)"
-        # yes, older SDKs omit the comma
-        [[ "$output" =~ Hello,?\ World! ]] && touch "$out"
-      '';
-    };
-  };
-
-  meta = with lib; {
-    description = builtins.getAttr type descriptions;
-    homepage = "https://dotnet.github.io/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kuznero mdarocha ];
-    mainProgram = "dotnet";
-    platforms = attrNames srcs;
   };
 })
diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index 9fb94277641f..394106793ef8 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -40,6 +40,8 @@ rec {
   sdk_2_2 = throw "Dotnet SDK 2.2 is EOL, please use 3.1 (LTS), 5.0 (Current) or 6.0 (LTS)";
   sdk_3_0 = throw "Dotnet SDK 3.0 is EOL, please use 3.1 (LTS), 5.0 (Current) or 6.0 (LTS)";
 
+  sdk = callPackage ./sdk { inherit (buildAttrs) buildNetSdk; };
+
   newtonsoft-json_11 = callPackage ./newtonsoft-json {
     version = "11.0.2";
     sha256 = "sha256-MHD2DXIdDJA3RicOU94/KA38VuN2csVV2Umcb4xGQzI=";
diff --git a/pkgs/development/compilers/dotnet/sdk/0001-make-tarball-deterministic.patch b/pkgs/development/compilers/dotnet/sdk/0001-make-tarball-deterministic.patch
new file mode 100644
index 000000000000..32094589be8c
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/sdk/0001-make-tarball-deterministic.patch
@@ -0,0 +1,57 @@
+From 162a057ff24dfd1e63ae15fc0e25464ebcb0c439 Mon Sep 17 00:00:00 2001
+From: David McFarland <corngood@gmail.com>
+Date: Wed, 31 Aug 2022 22:46:55 -0300
+Subject: [PATCH] make tarball deterministic
+
+---
+ .../Arcade/src/Tarball_WriteSourceRepoProperties.cs           | 4 ++--
+ src/SourceBuild/Arcade/tools/SourceBuildArcadeTarball.targets | 4 ++--
+ 2 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/src/SourceBuild/Arcade/src/Tarball_WriteSourceRepoProperties.cs b/src/SourceBuild/Arcade/src/Tarball_WriteSourceRepoProperties.cs
+index b6b2793f3..b4f6f61a7 100644
+--- a/src/SourceBuild/Arcade/src/Tarball_WriteSourceRepoProperties.cs
++++ b/src/SourceBuild/Arcade/src/Tarball_WriteSourceRepoProperties.cs
+@@ -105,7 +105,7 @@ private static DerivedVersion GetVersionInfo(string version, string commitCount)
+                 if (releaseParts.Length == 2)
+                 {
+                     // NuGet does this - arbitrary build IDs
+-                    return new DerivedVersion { OfficialBuildId = DateTime.Now.ToString("yyyyMMdd.1"), PreReleaseVersionLabel = releaseParts[0] };
++                    return new DerivedVersion { OfficialBuildId = "20220101.1", PreReleaseVersionLabel = releaseParts[0] };
+                 }
+                 else if (releaseParts.Length == 3)
+                 {
+@@ -139,7 +139,7 @@ private static DerivedVersion GetVersionInfo(string version, string commitCount)
+             {
+                 // finalized version number (x.y.z) - probably not our code
+                 // VSTest, Application Insights, Newtonsoft.Json do this
+-                return new DerivedVersion { OfficialBuildId = DateTime.Now.ToString("yyyyMMdd.1"), PreReleaseVersionLabel = string.Empty };
++                return new DerivedVersion { OfficialBuildId = "20220101.1", PreReleaseVersionLabel = string.Empty };
+             }
+ 
+             throw new FormatException($"Can't derive a build ID from version {version} (commit count {commitCount}, release {string.Join(";", nugetVersion.Release.Split('-', '.'))})");
+diff --git a/src/SourceBuild/Arcade/tools/SourceBuildArcadeTarball.targets b/src/SourceBuild/Arcade/tools/SourceBuildArcadeTarball.targets
+index a516a86cf..23db99e26 100644
+--- a/src/SourceBuild/Arcade/tools/SourceBuildArcadeTarball.targets
++++ b/src/SourceBuild/Arcade/tools/SourceBuildArcadeTarball.targets
+@@ -177,7 +177,7 @@
+       WorkingDirectory="$(TarballRepoSourceDir)" />
+ 
+     <Exec
+-      Command="git submodule foreach 'rm -rf %24%28git rev-parse --git-dir%29/objects ||:'"
++      Command="git submodule foreach 'cd %24%28git rev-parse --git-dir%29 %26%26 rm -rf objects/* logs index hooks packed-refs FETCH_HEAD ORIG_HEAD refs/* shallow'"
+       WorkingDirectory="$(TarballRepoSourceDir)"
+       Condition="$(PreserveTarballGitFolders) != 'true'" />
+ 
+@@ -191,7 +191,7 @@
+ 
+     <!-- Remove the git objects folder to free up tarball space -->
+     <Exec
+-      Command="rm -rf objects"
++      Command="rm -rf objects/* logs index hooks packed-refs FETCH_HEAD ORIG_HEAD refs/tags refs/remotes shallow"
+       WorkingDirectory="$(TarballRepoSourceDir).git"
+       Condition="$(PreserveTarballGitFolders) != 'true'" />
+ 
+-- 
+2.37.1
+
diff --git a/pkgs/development/compilers/dotnet/sdk/common.nix b/pkgs/development/compilers/dotnet/sdk/common.nix
new file mode 100644
index 000000000000..99e54b402223
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/sdk/common.nix
@@ -0,0 +1,43 @@
+{ stdenv
+, writeText
+, testers
+, finalPackage
+, runCommand
+, passthru ? {}
+}: let
+
+in {
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/dotnet --info
+  '';
+
+  setupHook = writeText "dotnet-setup-hook" ''
+    if [ ! -w "$HOME" ]; then
+      export HOME=$(mktemp -d) # Dotnet expects a writable home directory for its configuration files
+    fi
+
+    export DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1 # Dont try to expand NuGetFallbackFolder to disk
+    export DOTNET_NOLOGO=1 # Disables the welcome message
+    export DOTNET_CLI_TELEMETRY_OPTOUT=1
+  '';
+
+  passthru = rec {
+    tests = {
+      version = testers.testVersion {
+        package = finalPackage;
+      };
+
+      smoke-test = runCommand "dotnet-sdk-smoke-test" {
+        nativeBuildInputs = [ finalPackage ];
+      } ''
+        HOME=$(pwd)/fake-home
+        dotnet new console
+        dotnet build
+        output="$(dotnet run)"
+        # yes, older SDKs omit the comma
+        [[ "$output" =~ Hello,?\ World! ]] && touch "$out"
+      '';
+    };
+  } // passthru;
+}
diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
new file mode 100644
index 000000000000..349fe1a561bd
--- /dev/null
+++ b/pkgs/development/compilers/dotnet/sdk/default.nix
@@ -0,0 +1,272 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, jq
+, curl
+, cacert
+, zlib
+, icu
+, libunwind
+, libuuid
+, openssl
+, lttng-ust_2_12
+, buildFHSUserEnv
+, writeScript
+, mkNugetDeps
+, mkNugetSource
+, dotnetPackages
+, writeText
+, strace
+, glibcLocales
+, runCommand
+, fetchurl
+, unzip
+, zip
+, wget
+, git
+, clangStdenv
+, python3
+, cmake
+, libkrb5
+, llvm
+, pkg-config
+, testers
+, dotnet-sdk
+, buildNetSdk
+, dotnetCorePackages
+}:
+
+let
+  rids = { "x86_64-linux" = "linux-x64"; };
+
+  binary-rpath = lib.makeLibraryPath ([
+    stdenv.cc.cc
+    zlib
+    curl
+    icu
+    libunwind
+    libuuid
+    openssl
+  ] ++ lib.optional stdenv.isLinux lttng-ust_2_12);
+
+  bootstrap-sdk = buildNetSdk {
+    inherit icu;
+    version = "6.0.107";
+    srcs = {
+      x86_64-linux = {
+        url     = "https://download.visualstudio.microsoft.com/download/pr/1cf99a7b-0eb2-42b1-8902-7ba3bbc825c2/05c48fc1df50db04762a852b321779ce/dotnet-sdk-6.0.107-linux-x64.tar.gz";
+        sha512  = "cd03b0a04230371c5c6cc9368722123771a80e38f9a7dad9f831263b319821139d68e37f6e0321487f5fde86e96985965a12f0b3a74fe05d1e917d587775950f";
+      };
+    };
+    packages = { fetchNuGet }: [];
+  } // {
+    packages = let
+      artifacts = fetchurl {
+        url = "https://dotnetcli.azureedge.net/source-built-artifacts/assets/Private.SourceBuilt.Artifacts.6.0.107.tar.gz";
+        sha256 = "14mzn2wy6ny5n94f93gdbm0p7scx6qjph8n3bm2p8vnwkhbq35gw";
+      };
+
+      in stdenv.mkDerivation {
+        name = artifacts.name;
+
+        src = artifacts;
+
+        sourceRoot = ".";
+
+        nativeBuildInputs = [ unzip zip ];
+
+        postPatch = ''
+          for x in *.linux-x64.*.nupkg
+          do
+            mkdir .patch
+            pushd .patch
+            unzip -q ../"$x"
+            chmod -R +rw .
+            for p in $(find -type f); do
+              if isELF "$p"; then
+                echo "Patchelfing $p"
+                patchelf \
+                  --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" \
+                  "$p" ||:
+                patchelf \
+                  --set-rpath "${binary-rpath}" \
+                  "$p" ||:
+              fi
+            done
+            # Sets all timestamps to Jan 1 1980, the earliest mtime zips support.
+            find -exec touch -t 198001010000.00 {} +
+            zip -r ../"$x" .
+            popd
+            rm -rf .patch
+          done
+        '';
+
+        installPhase = ''
+          cp -Tr . $out
+        '';
+      };
+  };
+
+  dotnet-sdk-src = runCommand "dotnet-build-src" ({
+    outputHashAlgo = "sha256";
+    outputHash = "sha256-xnRd0ctsDrWGKca1xCArUz7J16P48Awnc7T3r6BnP+c=";
+    outputHashMode = "recursive";
+    nativeBuildInputs = [
+      wget
+      cacert
+      git
+      jq
+    ];
+    src = fetchFromGitHub {
+      owner = "dotnet";
+      repo = "installer";
+      rev = "refs/tags/v6.0.108";
+      sha256 = "sha256-ssGp9OiunlLXuVw1kpSxYzh7GbkO0AaMpDPqVZFyw+U=";
+      leaveDotGit = true;
+    };
+    DOTNET_INSTALL_DIR = bootstrap-sdk;
+    # https://github.com/NixOS/nixpkgs/issues/38991
+    # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
+    LOCALE_ARCHIVE = lib.optionalString stdenv.isLinux
+        "${glibcLocales}/lib/locale/locale-archive";
+  }) ''
+    cp -Tr "$src" src
+    chmod -R +w src
+    cd src
+    git remote add origin https://github.com/dotnet/installer.git
+    patch -p1 < ${./0001-make-tarball-deterministic.patch}
+    jq '.tools=(.tools|.dotnet="6.0.107"|del(.runtimes))' global.json > global.json~
+    mv global.json~ global.json
+    patchShebangs *.sh
+    HOME=$(pwd)/fake-home \
+    DotNetBuildFromSource=true \
+      ./build.sh /p:ArcadeBuildTarball=true /p:TarballDir=\"$out\" /p:OfficialBuildId=20220101.1
+  '';
+
+  mkSdk = bootstrap-sdk: clangStdenv.mkDerivation (finalAttrs: rec {
+    name = "dotnet-sdk";
+    version = "6.0.108";
+
+    src = dotnet-sdk-src;
+
+    nativeBuildInputs = [
+      curl
+      git # used for patching
+      python3
+      cmake
+      pkg-config
+    ];
+
+    buildInputs = [
+      llvm
+      zlib
+      icu
+    ] ++ lib.optional stdenv.isLinux lttng-ust_2_12;
+
+    postUnpack = ''
+      # The build process tries to overwrite some things in the sdk (e.g.
+      # SourceBuild.MSBuildSdkResolver.dll), so it needs to be mutable.
+      cp -Tr ${bootstrap-sdk} $sourceRoot/.dotnet
+      chmod -R +w $sourceRoot/.dotnet
+      # Sets all timestamps to Jan 1 1980, the earliest mtime zips support.
+      find "$sourceRoot" -exec touch -t 198001010000.00 {} +
+    '';
+
+    postPatch = ''
+      # If this exists, --with-packages doesn't work.
+      rm -fr packages/archive
+      # these get copied around, but the empty objects/ directories get skipped,
+      # causing the repo to be invalid
+      for x in src/source-build/.git src/source-build/.git/modules/src/*; do touch $x/objects/.keep; done
+      patchShebangs $(find -name \*.sh -type f -executable)
+      # I'm not sure why this is required, but these files seem to use the wrong
+      # property name.
+      sed -i 's:\bVersionBase\b:VersionPrefix:g' \
+        src/clicommandlineparser/eng/Versions.props \
+        src/xliff-tasks/eng/Versions.props
+      # stop looking in /etc/os-release for distro rid
+      substituteInPlace \
+        ./src/runtime/eng/native/init-distro-rid.sh \
+        --replace '[ -e "''${rootfsDir}/etc/os-release" ]' 'false'
+      substituteInPlace \
+        src/runtime/src/libraries/Native/Unix/System.Net.Security.Native/pal_gssapi.c \
+        --replace '"libgssapi_krb5.so.2"' '"${libkrb5}/lib/libgssapi_krb5.so.2"'
+      substituteInPlace \
+        src/runtime/src/libraries/Native/Unix/System.Globalization.Native/pal_icushim.c \
+        --replace '"libicui18n.so"' '"${icu}/lib/libicui18n.so"' \
+        --replace '"libicuuc.so"' '"${icu}/lib/libicuuc.so"' \
+        --replace 'libicuucName[64]' 'libicuucName[256]' \
+        --replace 'libicui18nName[64]' 'libicui18nName[256]'
+    '';
+
+    dontUseCmakeConfigure = true;
+
+    # https://github.com/NixOS/nixpkgs/issues/38991
+    # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
+    LOCALE_ARCHIVE = lib.optionalString stdenv.isLinux
+        "${glibcLocales}/lib/locale/locale-archive";
+
+    buildFlags = [
+      "--clean-while-building"
+      "--with-sdk" ".dotnet"
+      "--with-packages" bootstrap-sdk.packages
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      # If version is set, it overrides the version of certain packages, such as
+      # newtonsoft-json, which breaks things that depend on it.
+
+      # CLR_CC/CXX need to be set to stop the build system from using clang-11,
+      # which is unwrapped
+
+      # icu needs to be in the LD path so the newly built libraries will work
+      # before being patched in fixup
+
+      # Nuget needs a writable home dir.
+
+      version= \
+      CLR_CC=$(command -v clang) \
+      CLR_CXX=$(command -v clang++) \
+      HOME=$(pwd)/fake-home \
+      DOTNET_RUNTIME_ID=${dotnetCorePackages.systemToDotnetRid stdenv.targetPlatform.system} \
+        ./build.sh $buildFlags
+
+      runHook postBuild
+    '';
+
+    outputs = [ "out" "packages" ];
+
+    installPhase = ''
+      runHook preInstall
+      mkdir "$out"
+      tar -C "$out" -xzf "$(pwd)"/artifacts/x64/Release/dotnet-sdk-${version}-linux-x64.tar.gz
+      mkdir "$out"/bin
+      ln -s "$out"/dotnet "$out"/bin/dotnet
+      mkdir "$packages"
+      tar -C "$packages" -xzf "$(pwd)"/artifacts/x64/Release/Private.SourceBuilt.Artifacts.${version}.tar.gz
+      runHook postInstall
+    '';
+
+    # TODO
+    # passthru.updateScript = ./update.sh;
+
+    meta = with lib; {
+      description = "Core functionality needed to create .NET Core projects, that is shared between Visual Studio and CLI";
+      homepage = "https://dotnet.github.io/";
+      license = licenses.mit;
+      maintainers = with maintainers; [ corngood ];
+      mainProgram = "dotnet";
+      platforms = builtins.attrNames rids;
+    };
+  } // import ./common.nix {
+    inherit stdenv writeText testers runCommand;
+    inherit (finalAttrs) finalPackage;
+  });
+
+  stage0 = mkSdk bootstrap-sdk;
+  stage1 = mkSdk stage0;
+
+# TODO: switch to stage1?
+in stage0
