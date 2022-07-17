From: "Niklaus Giger" <niklaus.giger@member.fsf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcptt: init at 2.5.3
Date: Sun, 17 Jul 2022 15:51:02 +0000
Message-ID: <181863.patch.21ea512d8862@nixpkgs.nixlore.dev>
In-Reply-To: <181863@nixpkgs.nixlore.dev>
References: <181863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181863/commits/21ea512d886225ded612f8cf814eb1f7763958b8
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rcptt/default.nix | 81 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/applications/misc/rcptt/default.nix

diff --git a/pkgs/applications/misc/rcptt/default.nix b/pkgs/applications/misc/rcptt/default.nix
new file mode 100644
index 000000000000..7e3616ee25f2
--- /dev/null
+++ b/pkgs/applications/misc/rcptt/default.nix
@@ -0,0 +1,81 @@
+{
+  lib
+, pkgs
+, stdenv
+, fetchzip
+, fontconfig
+, freetype
+, glib
+, glib-networking
+, gsettings-desktop-schemas
+, gtk3
+, libsecret
+, makeDesktopItem
+, makeWrapper
+, unzip
+, webkitgtk
+, xorg
+, zlib
+}:
+stdenv.mkDerivation rec {
+  pname = "RCPTT";
+  version = "2.5.3";
+  src = fetchzip {
+    url = "https://download.eclipse.org/rcptt/release/${version}/ide/rcptt.ide-${version}-linux.gtk.x86_64.zip";
+    sha256 = "KofgdIHCmi0AeF7oQjp+kvkvuPX6+D7o2Z9U35qwJLA=";
+  };
+
+  buildInputs = with xorg; [
+    gsettings-desktop-schemas
+    makeWrapper
+  ];
+
+  desktopItem = makeDesktopItem {
+    name = "RCPTT";
+    exec = "rcptt";
+    icon = "rcptt";
+    comment = "RCP Testing Tool is a project for GUI testing automation of Eclipse-based applications.";
+    desktopName = "RCPTT";
+    genericName = "RCP Testing Tool";
+    categories = [ "Development" "IDE" "Java" ];
+  };
+
+  unpackPhase = ''
+    cp -rp $src/ $out/
+  '';
+
+  installPhase = with xorg; ''
+    chmod +w $out
+    interpreter=$(echo ${pkgs.glibc.out}/lib/ld-linux*.so.2)
+    libCairo=$out/eclipse/libcairo-swt.so
+    chmod +w $out/rcptt
+    patchelf --set-interpreter $interpreter $out/rcptt
+    patchelf --set-rpath ${lib.makeLibraryPath [freetype fontconfig gsettings-desktop-schemas libX11 libXrender zlib gtk3 glib-networking webkitgtk]} $out/rcptt
+    productId=${pname}
+    productVersion=${version}
+    export gtk3_version=`echo ${gtk3}  | cut -d '-' -f 3`
+    makeWrapper $out/rcptt $out/bin/rcptt \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [glib gtk3 libX11 libXext libXi libXrender libXtst libsecret webkitgtk zlib]} \
+      --prefix XDG_DATA_DIRS : "$XDG_DATA_DIRS:${gtk3}/share/gsettings-schemas/gtk+3-$gtk3_version" \
+      --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules" \
+      --add-flags "-configuration \$HOME/.eclipse/''${productId}_$productVersion/configuration"
+    mkdir -p $out/share/applications
+    cp ${desktopItem}/share/applications/* $out/share/applications
+    mkdir -p $out/share/pixmaps
+    mv $out/icon.xpm $out/share/pixmaps/rcptt.xpm
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.eclipse.org/rcptt";
+    description = "RCP Testing Tool for Eclipse RCP applications";
+    longDescription = ''
+      RCP Testing Tool is a project for GUI testing automation of Eclipse-based applications.
+      RCPTT is fully aware about Eclipse Platform's internals, hiding this complexity from end users
+      and allowing QA engineers to create highly reliable UI tests at great pace.
+    '';
+    maintainers = with maintainers; [ ngiger ];
+    license = licenses.epl20;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1861b2a81d5..c4a849cfd3c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10034,6 +10034,8 @@ with pkgs;
 
   rcon = callPackage ../tools/networking/rcon { };
 
+  rcptt = callPackage ../applications/misc/rcptt { };
+
   rdap = callPackage ../tools/networking/rdap { };
 
   rdbtools = callPackage ../development/tools/rdbtools { python = python3; };
