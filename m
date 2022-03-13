From: "Myles Offord" <moffor@essex.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bloodhound: init at 4.1.0
Date: Sun, 13 Mar 2022 21:26:33 +0000
Message-ID: <164043.patch.517a0d600d3b@nixpkgs.nixlore.dev>
In-Reply-To: <164043@nixpkgs.nixlore.dev>
References: <164043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164043/commits/517a0d600d3b44743045d828a671a98aab1c2804
X-GitHub-Login: Lyrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   6 +
 pkgs/applications/misc/bloodhound/default.nix | 127 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 135 insertions(+)
 create mode 100644 pkgs/applications/misc/bloodhound/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 47547d7f409b..3115224f7277 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7441,6 +7441,12 @@
     githubId = 39707188;
     name = "Lynn Dong";
   };
+  lyrain = {
+    email = "myles.offord+nix@gmail.com";
+    github = "Lyrain";
+    githubId = 2564924;
+    name = "Myles Offord";
+  };
   lyt = {
     email = "wheatdoge@gmail.com";
     name = "Tim Liou";
diff --git a/pkgs/applications/misc/bloodhound/default.nix b/pkgs/applications/misc/bloodhound/default.nix
new file mode 100644
index 000000000000..cffb3c79edc3
--- /dev/null
+++ b/pkgs/applications/misc/bloodhound/default.nix
@@ -0,0 +1,127 @@
+{ lib
+, stdenv
+, fetchurl
+, makeWrapper
+, alsa-lib
+, at-spi2-atk
+, at-spi2-core
+, atk
+, cairo
+, cups
+, dbus
+, expat
+, fontconfig
+, freetype
+, gdk-pixbuf
+, glib
+, gnome2
+, gtk3
+, libGL
+, libappindicator-gtk3
+, libdrm
+, libnotify
+, libpulseaudio
+, libuuid
+, libxcb
+, libxkbcommon
+, libxshmfence
+, mesa
+, nspr
+, nss
+, pango
+, systemd
+, unzip
+, xdg-utils
+, xorg
+}:
+stdenv.mkDerivation rec {
+  pname = "bloodhound";
+  binaryName = "BloodHound";
+  version = "4.1.0";
+  src = fetchurl {
+    url = "https://github.com/BloodHoundAD/BloodHound/releases/download/${version}/BloodHound-linux-x64.zip";
+    sha256 = "sha256-Sxll+yjFCv9jK65R4r/uFTAJeX8rV2kyB200cvmErmY=";
+  };
+
+  rpath = lib.makeLibraryPath [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    fontconfig
+    freetype
+    gdk-pixbuf
+    glib
+    gnome2.GConf
+    gtk3
+    libGL
+    libappindicator-gtk3
+    libdrm
+    libnotify
+    libpulseaudio
+    libuuid
+    libxcb
+    libxkbcommon
+    mesa
+    nspr
+    nss
+    pango
+    systemd
+    xorg.libX11
+    xorg.libXScrnSaver
+    xorg.libXcomposite
+    xorg.libXcursor
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXi
+    xorg.libXrandr
+    xorg.libXrender
+    xorg.libXtst
+    xorg.libxkbfile
+    xorg.libxshmfence
+  ] + ":${stdenv.cc.cc.lib}/lib64";
+
+  buildInputs = [
+    gtk3 # needed for GSETTINGS_SCHEMAS_PATH
+  ];
+
+  nativeBuildInputs = [ makeWrapper unzip ];
+
+  dontUnpack = true;
+  dontBuild = true;
+  dontPatchELF = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    unzip $src
+    mkdir -p $out
+    mkdir -p $out/{bin,lib/${binaryName}}
+    mv BloodHound-linux-x64/* $out/lib/${binaryName}
+    chmod +x $out/lib/${binaryName}/${binaryName}
+
+    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
+       $out/lib/${binaryName}/${binaryName}
+
+    makeWrapper $out/lib/${binaryName}/${binaryName} $out/bin/${binaryName} \
+      --prefix XDG_DATA_DIRS : $GSETTINGS_SCHEMAS_PATH \
+      --prefix PATH : ${lib.makeBinPath [xdg-utils]} \
+      --prefix LD_LIBRARY_PATH : ${rpath}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Six Degrees of Domain Admin";
+    homepage = "https://github.com/BloodHoundAD/BloodHound";
+    downloadPage = "https://github.com/BloodHoundAD/BloodHound/release";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ lyrain ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eda0775dd6f3..ccb12a90759d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24842,6 +24842,8 @@ with pkgs;
 
   blogc = callPackage ../applications/misc/blogc { };
 
+  bloodhound = callPackage ../applications/misc/bloodhound { };
+
   blucontrol = callPackage ../applications/misc/blucontrol/wrapper.nix {
     inherit (haskellPackages) ghcWithPackages;
   };
