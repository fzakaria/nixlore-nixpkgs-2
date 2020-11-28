From: "Ivan" <ivan@vanbeast.in.ua>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eddie-ui: init at 2.20.0
Date: Sat, 28 Nov 2020 02:18:10 +0000
Message-ID: <105195.patch.cce47ea218bf@nixpkgs.nixlore.dev>
In-Reply-To: <105195@nixpkgs.nixlore.dev>
References: <105195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105195/commits/cce47ea218bf7c2b76d76701ad91674f49dcb613
X-GitHub-Login: vanbeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/eddie-ui/default.nix           | 104 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/applications/networking/eddie-ui/default.nix

diff --git a/pkgs/applications/networking/eddie-ui/default.nix b/pkgs/applications/networking/eddie-ui/default.nix
new file mode 100644
index 000000000000..2996aa5b24f0
--- /dev/null
+++ b/pkgs/applications/networking/eddie-ui/default.nix
@@ -0,0 +1,104 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, mono
+, dotnet-sdk
+, which
+, pkg-config
+, gtk2
+, libappindicator-gtk2
+, lzma
+, libselinux
+, libsepol
+, fribidi
+, libthai
+, libdatrie
+, xorg
+, openvpn
+, stunnel
+}:
+
+stdenv.mkDerivation rec {
+  pname = "eddie-ui";
+  version = "2.20.0";
+
+  arch = if stdenv.system == "i686-linux"
+    then "x86"
+    else "x64";
+
+  src = fetchFromGitHub {
+    owner = "AirVPN";
+    repo = "Eddie";
+    rev = version;
+    sha256 = "0wack2xc5vk2b5i6knhqqcppdc3cml1swys3kprdpazrcim79yvg";
+  };
+
+  buildInputs = [ openvpn mono stunnel ];
+  nativeBuildInputs = [
+    pkg-config which cmake dotnet-sdk gtk2 lzma.dev libappindicator-gtk2.dev
+    libselinux libsepol fribidi libthai libdatrie xorg.libXdmcp
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  postPatch = ''
+    # Fix libappindicator include directory
+    substituteInPlace src/UI.GTK.Linux.Tray/CMakeLists.txt \
+      --replace '/usr/include/libappindicator-0.1' '${libappindicator-gtk2.dev}/include/libappindicator-0.1';
+
+    # doesn't build with '-static' option, so removing it in line 35
+    substituteInPlace src/App.CLI.Linux.Elevated/build.sh --replace '-static -pthread' '-pthread'
+
+    chmod -R +w .
+    find . -type f -iname "*.sh" -exec chmod +x {} \;
+    patchShebangs .
+  '';
+
+  buildPhase = ''
+    # Compile C# sources
+    xbuild /verbosity:minimal /p:Configuration="Release" /p:Platform="$arch" src/eddie2.linux.ui.sln
+
+    # Compile C sources (Tray)
+    cd src/UI.GTK.Linux.Tray
+    ./build-$arch.sh
+    cd ../..
+
+    # Compile C sources
+    src/eddie.linux.postbuild.sh "src/App.Forms.Linux/bin/$arch/Release/" ui $arch Release
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mkdir -p $out/lib/eddie-ui
+    cp repository/linux_arch/bundle/eddie-ui/usr/bin/eddie-ui $out/bin/eddie-ui
+    substituteInPlace $out/bin/eddie-ui --replace '/usr/' $out/
+    chmod +x $out/bin/eddie-ui
+    cp -r ./src/App.Forms.Linux/bin/$arch/Release/* $out/lib/eddie-ui
+    mv $out/lib/eddie-ui/App.Forms.Linux.exe $out/lib/eddie-ui/eddie-ui.exe
+    mkdir -p $out/share/eddie-ui/lang
+    cp common/cacert.pem $out/share/eddie-ui/
+    cp common/icon.png $out/share/eddie-ui/
+    cp common/icon_gray.png $out/share/eddie-ui/
+    cp common/icon.png $out/share/eddie-ui/tray.png
+    cp common/icon_gray.png $out/share/eddie-ui/tray_gray.png
+    cp common/iso-3166.json $out/share/eddie-ui/iso-3166.json
+    cp common/lang/inv.json $out/share/eddie-ui/lang/inv.json
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "AirVPN GUI Client";
+    longDescription = ''
+        Eddie is a OpenVPN GUI for AirVPN. AirVPN is based on OpenVPN and operated by activists and hacktivists in defence of net neutrality, privacy and against censorship.
+    '';
+    homepage = "https://eddie.website/";
+    changelog = "https://eddie.website/changelog/?software=client&format=html";
+    maintainers = with maintainers; [vanbeast];
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb66cdde0eed..4792534c80bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22203,6 +22203,8 @@ in
 
   edbrowse = callPackage ../applications/editors/edbrowse { };
 
+  eddie-ui = callPackage ../applications/networking/eddie-ui/default.nix { };
+
   ekho = callPackage ../applications/audio/ekho { };
 
   electron-cash = libsForQt5.callPackage ../applications/misc/electron-cash { };
