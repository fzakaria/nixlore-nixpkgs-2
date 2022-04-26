From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] Added wrapper(need tweaking)
Date: Tue, 26 Apr 2022 16:27:59 +0000
Message-ID: <170443.patch.1d19a22c1e83@nixpkgs.nixlore.dev>
In-Reply-To: <170443@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443/commits/1d19a22c1e83d0d3d6328c0100a49dfe1089f225
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ue5/default.nix   |  97 +-------------------
 pkgs/games/ue5/unwrapped.nix |  95 +++++++++++++++++++
 pkgs/games/ue5/wrapper.nix   | 172 +++++++++++++++++++++++++++++++++++
 3 files changed, 271 insertions(+), 93 deletions(-)
 create mode 100644 pkgs/games/ue5/unwrapped.nix
 create mode 100644 pkgs/games/ue5/wrapper.nix

diff --git a/pkgs/games/ue5/default.nix b/pkgs/games/ue5/default.nix
index fcb6c0d53281..51e1a21038e0 100644
--- a/pkgs/games/ue5/default.nix
+++ b/pkgs/games/ue5/default.nix
@@ -1,95 +1,6 @@
-{ callPackage, stdenv, unzip, fetchurl, requireFile, dotnet-sdk_3, lib, writeScript, dotnetPackages, linkFarmFromDrvs, ... }:
-
-
-if !lib.versionAtLeast dotnet-sdk_3.version "3.1" then
-  throw "Dotnet sdk has to be atleast 3.1 or newer"
-else
+{ callPackage, ...}:
 
 let
-  fhsenv = callPackage ./fhsenv.nix {};
-
-  deps = import ./cdn-deps.nix { inherit fetchurl; };
-  linkDeps = writeScript "link-deps.sh" (lib.concatMapStringsSep "\n" (hash:
-
-  let prefix = lib.concatStrings (lib.take 2 (lib.stringToCharacters hash));
-  in ''
-    mkdir -p .git/ue4-gitdeps/${prefix}
-    ln -s ${lib.getAttr hash deps} .git/ue4-gitdeps/${prefix}/${hash}
-  '') (lib.attrNames deps));
-
-  clangBundledToolchain = fetchurl {
-    url = "http://cdn.unrealengine.com/Toolchain_Linux/native-linux-v19_clang-11.0.1-centos7.tar.gz";
-    sha256 = "tlDwsQKpXi8qKQ3Ywe5BKYx1lnzr4Z8kIA6jqEkBRhM=";
-  };
-
-  # From buildDotnetModule
-  _nugetDeps = linkFarmFromDrvs "ue5-nuget-deps" (import ./nuget-deps.nix {
-    fetchNuGet = { name, version, sha256 }: fetchurl {
-      name = "nuget-${name}-${version}.nupkg";
-      url = "https://www.nuget.org/api/v2/package/${name}/${version}";
-      inherit sha256;
-    };
-  });
-
-in stdenv.mkDerivation rec {
-  pname = "ue5";
-  version = "5.0.1";
-
-  sourceRoot = "UnrealEngine-${version}-release";
-
-  src = requireFile {
-    name = "${sourceRoot}.zip";
-    url = "https://github.com/EpicGames/UnrealEngine/releases/tag/${version}-release";
-    sha256 = "1v2rlq8fv95lk4g6r0a4yx47wz9y1ygas1pq71wf4df4y865nm09";
-  };
-
-  buildInputs = [ dotnetPackages.Nuget ];
-
-  DOTNET_SKIP_FIRST_TIME_EXPERIENCE = "1";
-  DOTNET_CLI_TELEMETRY_OPTOUT = "1";
-  DOTNET_SYSTEM_GLOBALIZATION_INVARIANT = "1";
-  UE_USE_SYSTEM_MONO = "1";
-  UE_USE_SYSTEM_DOTNET = "1";
-
-  unpackPhase = ''
-    ${unzip}/bin/unzip $src
-  '';
-
-  configurePhase = ''
-    export HOME=$(mktemp -d)
-    export http_proxy="nodownloads"
-
-    nuget sources Add -Name nixos -Source "$HOME/nixos"
-    nuget init "${_nugetDeps}" "$HOME/nixos"
-
-
-    mkdir -p $HOME/.nuget/NuGet
-
-    cp $HOME/.config/NuGet/NuGet.Config $HOME/.nuget/NuGet
-
-    echo "Copy the symlinks for the gitdeps"
-    ${linkDeps}
-    cp ${./SetupDotnet.sh} Engine/Build/BatchFiles/Linux/SetupDotnet.sh
-    mkdir -p .git/ue4-sdks/
-    cp ${clangBundledToolchain} .git/ue4-sdks/v19_clang-11.0.1-centos7.tar.gz
-
-  '';
-
-  buildPhase = ''
-    echo "Starting UE5 FHS"
-    ${fhsenv}/bin/build-ue5
-  '';
-
-  installPhase = ''
-    mkdir -p $out
-    mv * $out/
-  '';
-
-  meta = {
-    description = "A suite of integrated tools for game developers to design and build games, simulations, and visualizations";
-    homepage = "https://www.unrealengine.com/en-US/unreal-engine-5";
-    license = lib.licenses.unfree;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.juliosueiras ];
-  };
-}
+  ue5-unwrapped = callPackage ./unwrapped.nix {};
+  ue5 = callPackage ./wrapper.nix { inherit ue5-unwrapped; };
+in ue5
diff --git a/pkgs/games/ue5/unwrapped.nix b/pkgs/games/ue5/unwrapped.nix
new file mode 100644
index 000000000000..adc367095829
--- /dev/null
+++ b/pkgs/games/ue5/unwrapped.nix
@@ -0,0 +1,95 @@
+{ callPackage, stdenv, unzip, fetchurl, requireFile, dotnet-sdk_3, lib, writeScript, dotnetPackages, linkFarmFromDrvs, ... }:
+
+
+if !lib.versionAtLeast dotnet-sdk_3.version "3.1" then
+  throw "Dotnet sdk has to be atleast 3.1 or newer"
+else
+
+let
+  fhsenv = callPackage ./fhsenv.nix {};
+
+  deps = import ./cdn-deps.nix { inherit fetchurl; };
+  linkDeps = writeScript "link-deps.sh" (lib.concatMapStringsSep "\n" (hash:
+
+  let prefix = lib.concatStrings (lib.take 2 (lib.stringToCharacters hash));
+  in ''
+    mkdir -p .git/ue4-gitdeps/${prefix}
+    ln -s ${lib.getAttr hash deps} .git/ue4-gitdeps/${prefix}/${hash}
+  '') (lib.attrNames deps));
+
+  clangBundledToolchain = fetchurl {
+    url = "http://cdn.unrealengine.com/Toolchain_Linux/native-linux-v19_clang-11.0.1-centos7.tar.gz";
+    sha256 = "tlDwsQKpXi8qKQ3Ywe5BKYx1lnzr4Z8kIA6jqEkBRhM=";
+  };
+
+  # From buildDotnetModule
+  _nugetDeps = linkFarmFromDrvs "ue5-nuget-deps" (import ./nuget-deps.nix {
+    fetchNuGet = { name, version, sha256 }: fetchurl {
+      name = "nuget-${name}-${version}.nupkg";
+      url = "https://www.nuget.org/api/v2/package/${name}/${version}";
+      inherit sha256;
+    };
+  });
+
+in stdenv.mkDerivation rec {
+  pname = "ue5-unwrapped";
+  version = "5.0.1";
+
+  sourceRoot = "UnrealEngine-${version}-release";
+
+  src = requireFile {
+    name = "${sourceRoot}.zip";
+    url = "https://github.com/EpicGames/UnrealEngine/releases/tag/${version}-release";
+    sha256 = "1v2rlq8fv95lk4g6r0a4yx47wz9y1ygas1pq71wf4df4y865nm09";
+  };
+
+  buildInputs = [ dotnetPackages.Nuget ];
+
+  DOTNET_SKIP_FIRST_TIME_EXPERIENCE = "1";
+  DOTNET_CLI_TELEMETRY_OPTOUT = "1";
+  DOTNET_SYSTEM_GLOBALIZATION_INVARIANT = "1";
+  UE_USE_SYSTEM_MONO = "1";
+  UE_USE_SYSTEM_DOTNET = "1";
+
+  unpackPhase = ''
+    ${unzip}/bin/unzip $src
+  '';
+
+  configurePhase = ''
+    export HOME=$(mktemp -d)
+    export http_proxy="nodownloads"
+
+    nuget sources Add -Name nixos -Source "$HOME/nixos"
+    nuget init "${_nugetDeps}" "$HOME/nixos"
+
+
+    mkdir -p $HOME/.nuget/NuGet
+
+    cp $HOME/.config/NuGet/NuGet.Config $HOME/.nuget/NuGet
+
+    echo "Copy the symlinks for the gitdeps"
+    ${linkDeps}
+    cp ${./SetupDotnet.sh} Engine/Build/BatchFiles/Linux/SetupDotnet.sh
+    mkdir -p .git/ue4-sdks/
+    cp ${clangBundledToolchain} .git/ue4-sdks/v19_clang-11.0.1-centos7.tar.gz
+
+  '';
+
+  buildPhase = ''
+    echo "Starting UE5 FHS"
+    ${fhsenv}/bin/build-ue5
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    mv * $out/
+  '';
+
+  meta = {
+    description = "A suite of integrated tools for game developers to design and build games, simulations, and visualizations";
+    homepage = "https://www.unrealengine.com/en-US/unreal-engine-5";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.juliosueiras ];
+  };
+}
diff --git a/pkgs/games/ue5/wrapper.nix b/pkgs/games/ue5/wrapper.nix
new file mode 100644
index 000000000000..a1e6b54097d8
--- /dev/null
+++ b/pkgs/games/ue5/wrapper.nix
@@ -0,0 +1,172 @@
+{ buildFHSUserEnvBubblewrap
+, stdenv
+, lib
+, writeShellScript
+, xorg
+, curl
+, libdrm
+, openssl
+, zlib
+, dotnet-sdk_3
+, lttng-ust
+, krb5Full
+, vulkan-loader
+, vulkan-tools
+, vulkan-extension-layer
+, vulkan-validation-layers
+, linuxPackages
+, libGL
+, mesa
+, xdg-user-dirs
+, pkg-config
+, git
+, python2
+, mono
+, libgcc
+, cmake
+, udev
+, SDL2
+, dbus
+, alsaLib
+, pango
+, nspr
+, atk
+, atkmm
+, at-spi2-atk
+, nss
+, glib
+, cairo
+, gobject-introspection
+, expat
+, gio-sharp
+, at-spi2-core
+, ue5-unwrapped
+, ... }:
+
+let
+  libPath = lib.makeLibraryPath [
+    xorg.libX11
+    xorg.libXScrnSaver
+    xorg.libXau
+    xorg.libXcursor
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXi
+    xorg.libXrandr
+    xorg.libXrender
+    xorg.libXxf86vm
+    xorg.libxcb
+    openssl
+  ];
+  common = [
+    libdrm
+
+    xorg.libX11
+    xorg.libXau
+    xorg.libxcb
+    xorg.libXcursor
+    xorg.libXtst
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXi
+    xorg.libXcomposite
+    xorg.libXinerama
+    xorg.libXrandr
+    xorg.libXrender
+    xorg.libXScrnSaver
+    curl
+    xorg.libXxf86vm
+    xorg.libXdamage
+    zlib
+    dotnet-sdk_3
+    lttng-ust
+    krb5Full
+
+    vulkan-loader
+    vulkan-tools
+    vulkan-extension-layer
+    vulkan-validation-layers
+  ];
+
+  LD_LIBRARY_PATH = lib.makeLibraryPath([
+    stdenv.cc.cc.lib
+  ] ++ common);
+in buildFHSUserEnvBubblewrap {
+  name = "UnrealEditor";
+
+  # Adapated from Steam wrapper
+  extraBuildCommands = ''
+    if [ -f $out/usr/share/vulkan/icd.d/nvidia_icd.json ]; then
+      cp $out/usr/share/vulkan/icd.d/nvidia_icd{,32}.json
+      nvidia32Lib=$(realpath $out/lib32/libGLX_nvidia.so.0 | cut -d'/' -f-4)
+      escapedNvidia32Lib="''${nvidia32Lib//\//\\\/}"
+      sed -i "s/\/nix\/store\/.*\/lib\/libGLX_nvidia\.so\.0/$escapedNvidia32Lib\/lib\/libGLX_nvidia\.so\.0/g" $out/usr/share/vulkan/icd.d/nvidia_icd32.json
+    fi
+  '';
+
+  # Adapated from Steam wrapper
+  runScript = "${writeShellScript "run-ue5" ''
+    export DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1
+    export UE_USE_SYSTEM_MONO=1
+    export UE_USE_SYSTEM_DOTNET=1
+    export DOTNET_ROOT=$(dirname $(realpath $(which dotnet)))
+    export VK_ICD_FILENAMES=/usr/share/vulkan/icd.d/intel_icd.x86_64.json:/usr/share/vulkan/icd.d/intel_icd.i686.json:/usr/share/vulkan/icd.d/lvp_icd.x86_64.json:/usr/share/vulkan/icd.d/lvp_icd.i686.json:/usr/share/vulkan/icd.d/nvidia_icd.json:/usr/share/vulkan/icd.d/nvidia_icd32.json:/usr/share/vulkan/icd.d/radeon_icd.x86_64.json:/usr/share/vulkan/icd.d/radeon_icd.i686.json
+    export __GL_SHADER_DISK_CACHE_SKIP_CLEANUP=1
+
+    sharedir="${ue5-unwrapped}"
+
+    workdir="$HOME/.config/unreal-engine-nix-workdir"
+    if [ ! -e "$workdir" ]; then
+      mkdir -p "$workdir"
+      ${xorg.lndir}/bin/lndir "$sharedir" "$workdir"
+      unlink "$workdir/Engine/Binaries/Linux/UnrealEditor"
+      cp "$sharedir/Engine/Binaries/Linux/UnrealEditor" "$workdir/Engine/Binaries/Linux/UnrealEditor"
+    fi
+
+    cd "$workdir/Engine/Binaries/Linux"
+    export PATH="${xdg-user-dirs}/bin''${PATH:+:}$PATH"
+    export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:${LD_LIBRARY_PATH}:$workdir/Engine/Binaries/Linux:$workdir/Engine/Binaries/ThirdParty/nvTextureTools/Linux/x86_64-unknown-linux-gnu/"
+    exec ./UnrealEditor "$@"
+  ''}";
+
+  unshareIpc = false;
+  unsharePid = false;
+
+  targetPkgs = pkgs: with pkgs; [
+    dotnet-sdk_3
+    pkg-config
+    git
+    python2
+    mono
+    libgcc
+    cmake
+    udev
+    SDL2.dev
+    dbus
+    alsaLib
+    pango
+    nspr
+    atk
+    atkmm
+    at-spi2-atk
+    nss
+    glib
+    cairo
+    gobject-introspection
+    expat
+    gio-sharp
+    at-spi2-core
+    vulkan-tools
+    vulkan-extension-layer
+    vulkan-validation-layers
+    openssl
+    mesa
+  ];
+
+  multiPkgs =  pkgs: with pkgs; [ 
+    linuxPackages.nvidia_x11_beta
+    vulkan-loader
+    libGL
+    mesa.drivers
+  ];
+}
