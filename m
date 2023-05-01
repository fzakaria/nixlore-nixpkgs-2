From: "Jonathan Boyle" <programmerfalcon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vpuppr: init at 0.9.0
Date: Mon, 01 May 2023 12:51:03 +0000
Message-ID: <229281.patch.5be920fe55b9@nixpkgs.nixlore.dev>
In-Reply-To: <229281@nixpkgs.nixlore.dev>
References: <229281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229281/commits/5be920fe55b964017022f8c6f7bfabf8b5d85046
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/vpuppr/default.nix | 112 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 114 insertions(+)
 create mode 100644 pkgs/applications/graphics/vpuppr/default.nix

diff --git a/pkgs/applications/graphics/vpuppr/default.nix b/pkgs/applications/graphics/vpuppr/default.nix
new file mode 100644
index 000000000000..903031352f3e
--- /dev/null
+++ b/pkgs/applications/graphics/vpuppr/default.nix
@@ -0,0 +1,112 @@
+{ lib
+, stdenv
+, alsa-lib
+, gcc-unwrapped
+, git
+, libGLU
+, libglvnd
+, libpulseaudio
+, perl
+, zlib
+, udev
+, libX11
+, libXcursor
+, libXext
+, libXfixes
+, libXi
+, libXinerama
+, libXrandr
+, libXrender
+, fetchzip
+, autoPatchelfHook
+, copyDesktopItems
+, makeDesktopItem
+, fetchurl
+, makeWrapper
+}:
+
+stdenv.mkDerivation rec {
+  pname = "vpuppr";
+  version = "0.9.0";
+
+  src = fetchzip {
+    url = "https://github.com/virtual-puppet-project/vpuppr/releases/download/${version}/vpuppr_${version}_linux.zip";
+    hash = "sha256-JKiVM1N/NOa5StqUG+BV7ZvNZmDfi5jNKaeWJLy/pTA=";
+  };
+
+  icon = fetchurl {
+    url = "https://github.com/virtual-puppet-project/vpuppr/raw/${version}/assets/osfgd_icon.png";
+    hash = "sha256-2SdiUCfHLhbMKzpfyulp/qDGShNwCvMXotkBH0I7VDM=";
+  };
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Virtual Puppet Project";
+      desktopName = "Virtual Puppet Project";
+      comment = "VTuber application made with Godot 3.5";
+      exec = "vpuppr";
+      icon = "vpuppr_icon";
+      categories = [ "Graphics" "AudioVideo" "Recorder" ];
+      terminal = false;
+    })
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    gcc-unwrapped.lib
+    git
+    libGLU
+    libglvnd
+    libpulseaudio
+    perl
+    zlib
+    udev
+    libX11
+    libXcursor
+    libXext
+    libXfixes
+    libXi
+    libXinerama
+    libXrandr
+    libXrender
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    # vpuppr requires its resources to be in the same directory as the executable
+    # hence we place everything in share first and symlink the executable to bin
+
+    mkdir -p $out/share/vpuppr
+    cp -r resources $out/share/vpuppr/
+    cp vpuppr.pck $out/share/vpuppr/
+    install -Dm555 vpuppr.x86_64 $out/share/vpuppr/vpuppr.x86_64
+
+    mkdir -p $out/bin
+    ln -s $out/share/vpuppr/vpuppr.x86_64 $out/bin/vpuppr
+
+    wrapProgram $out/bin/vpuppr \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}"
+
+    mkdir -p $out/share/icons
+    cp ${icon} $out/share/icons/vpuppr_icon.png
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "VTuber application made with Godot 3.5";
+    homepage = "https://github.com/virtual-puppet-project/vpuppr";
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ jonboylecoding ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d42546d920c7..7e3ea06cecf7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13845,6 +13845,8 @@ with pkgs;
 
   vpn-slice = python3Packages.callPackage ../tools/networking/vpn-slice { };
 
+  vpuppr = callPackage ../applications/graphics/vpuppr { };
+
   vp = callPackage ../applications/misc/vp {
     # Enable next line for console graphics. Note that
     # it requires `sixel` enabled terminals such as mlterm
