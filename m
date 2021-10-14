From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stellaris: init at 3.1.2.50367
Date: Thu, 14 Oct 2021 07:42:31 +0000
Message-ID: <141610.patch.3136cd503f2b@nixpkgs.nixlore.dev>
In-Reply-To: <141610@nixpkgs.nixlore.dev>
References: <141610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141610/commits/3136cd503f2b1c03a3c0667ee7f28b0859e2139e
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-gog-package/default.nix             | 59 ++++++++++++++
 .../build-gog-package/gogextract.nix          | 29 +++++++
 pkgs/build-support/fetchgog/default.nix       | 17 ++++
 pkgs/games/stellaris/default.nix              | 77 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 ++
 5 files changed, 189 insertions(+)
 create mode 100644 pkgs/build-support/build-gog-package/default.nix
 create mode 100644 pkgs/build-support/build-gog-package/gogextract.nix
 create mode 100644 pkgs/build-support/fetchgog/default.nix
 create mode 100644 pkgs/games/stellaris/default.nix

diff --git a/pkgs/build-support/build-gog-package/default.nix b/pkgs/build-support/build-gog-package/default.nix
new file mode 100644
index 000000000000..3d7e85888916
--- /dev/null
+++ b/pkgs/build-support/build-gog-package/default.nix
@@ -0,0 +1,59 @@
+{ stdenv
+, gogextract
+, unzip
+, makeWrapper
+, autoPatchelfHook
+, imagemagick
+, makeDesktopItem
+}:
+
+{ pname
+, displayName ? pname
+, nativeBuildInputs ? [ ]
+, unpackPhase ? ""
+, installPhase ? ""
+, ...
+}@attrs:
+stdenv.mkDerivation (attrs // {
+  nativeBuildInputs = nativeBuildInputs ++ [
+    gogextract
+    unzip
+    makeWrapper
+    autoPatchelfHook
+    imagemagick
+  ];
+
+  desktopItem = makeDesktopItem {
+    name = pname;
+    exec = pname;
+    icon = pname;
+    desktopName = displayName;
+    categories = "Game;";
+  };
+
+  unpackPhase = ''
+    gogextract $src .
+    unzip data.zip
+    ${unpackPhase}
+  '';
+
+  # This was written for Stellaris, and might need tweaking to work with other games.
+  installPhase = ''
+    mkdir -p $out
+    echo '  copying files'
+    cp -R data/noarch $out/data
+    echo '  installing executables'
+    makeWrapper $out/data/game/$pname $out/bin/$pname
+    install -Dm644 -t $out/share/applications $desktopItem/share/applications/*
+
+    echo '  installing icons'
+    for n in 16 24 32 48 64 96 128 256; do
+      size=$n"x"$n
+      mkdir -p $out/share/icons/hicolor/$size/apps
+      convert data/noarch/support/icon.png \
+        -resize $size \
+        $out/share/icons/hicolor/$size/apps/$pname.png
+    done
+    ${installPhase}
+  '';
+})
diff --git a/pkgs/build-support/build-gog-package/gogextract.nix b/pkgs/build-support/build-gog-package/gogextract.nix
new file mode 100644
index 000000000000..d3f15e66a92b
--- /dev/null
+++ b/pkgs/build-support/build-gog-package/gogextract.nix
@@ -0,0 +1,29 @@
+{ stdenv, lib, python3, fetchFromGitHub }:
+stdenv.mkDerivation rec {
+  pname = "gogextract";
+  version = "6601b32feacecd18bc12f0a4c23a063c3545a095";
+
+  src = fetchFromGitHub {
+    owner = "Yepoleb";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-BTtm3Tn2hFS512w+IcJQfGKSgi2dpYLg1VxNXRODBEI=";
+  };
+
+  buildInputs = [ python3 ];
+
+  doBuild = false;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $src/gogextract.py $out/bin/gogextract
+  '';
+
+  meta = with lib; {
+    description = "Script for unpacking GOG Linux installers";
+    homepage = "https://github.com/Yepoleb/gogextract";
+    license = licenses.mit;
+    maintainers = with maintainers; [ pmc ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/build-support/fetchgog/default.nix b/pkgs/build-support/fetchgog/default.nix
new file mode 100644
index 000000000000..45ef2d100a1a
--- /dev/null
+++ b/pkgs/build-support/fetchgog/default.nix
@@ -0,0 +1,17 @@
+{ requireFile }:
+
+# How to find slug:
+# Go to the downloads page on your GOG account, hover over the game installer
+# download link, and check the part of the path following "downloads/".
+{ slug, filename, sha256 }:
+requireFile rec {
+  name = filename;
+  inherit sha256;
+  url = "https://www.gog.com/downloads/${slug}/en3installer0";
+  message = ''
+    Unfortunately, we cannot download ${slug} (${filename}) from GOG
+    automatically. Please go to ${url} to sign in to GOG and download it
+    yourself, and add it to the Nix store using
+      nix-store --add-fixed sha256 ${filename}
+  '';
+}
diff --git a/pkgs/games/stellaris/default.nix b/pkgs/games/stellaris/default.nix
new file mode 100644
index 000000000000..e70ae83b3d2a
--- /dev/null
+++ b/pkgs/games/stellaris/default.nix
@@ -0,0 +1,77 @@
+{ lib
+, buildGOGPackage
+, fetchGOG
+, gtk2-x11
+, zlib
+, nss
+, xorg
+, dbus_libs
+, cairo
+, nspr
+, alsaLib
+, gdk_pixbuf
+, gnome2
+, glib
+, expat
+, libuuid
+, atk
+, vivaldi-widevine
+, stdenv
+}:
+
+buildGOGPackage rec {
+  displayName = "Stellaris";
+  pname = "stellaris";
+  version = "3.1.2.50367";
+
+  src = fetchGOG {
+    slug = "stellaris";
+    filename = "${pname}_${builtins.replaceStrings ["."] ["_"] version}.sh";
+    sha256 = "sha256-86rXYSAjoggvw1cem3GHbYlvKWy7MasXg20KelU3I9Q=";
+  };
+
+  buildInputs = [
+    gtk2-x11
+    zlib
+    nss
+    dbus_libs
+    cairo
+    nspr
+    alsaLib
+    gdk_pixbuf
+    stdenv.cc.cc.lib
+    glib
+    expat
+    (vivaldi-widevine.overrideAttrs (super: {
+      installPhase = ''
+        ${super.installPhase}
+        install -vD libwidevinecdm.so $out/lib/libwidevinecdm.so
+      '';
+    }))
+    libuuid
+    atk
+  ] ++ (with gnome2; [ gtk pango ]) ++ (with xorg; [
+    libxcb
+    libXdamage
+    libX11
+    libXrandr
+    libXi
+    libXcomposite
+    libXrender
+    libXext
+    libXcursor
+    libXScrnSaver
+    libXfixes
+    libICE
+    libXtst
+    libSM
+  ]);
+
+  meta = with lib; {
+    description = "A science fiction 4x grand strategy game, purchased from GOG.com";
+    homepage = "https://www.paradoxplaza.com/stellaris";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ pmc ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ce1bb73baf0..ddb509a1d2df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -220,6 +220,9 @@ with pkgs;
   buildFHSUserEnvChroot = callPackage ../build-support/build-fhs-userenv { };
   buildFHSUserEnvBubblewrap = callPackage ../build-support/build-fhs-userenv-bubblewrap { };
 
+  buildGOGPackage = callPackage ../build-support/build-gog-package { };
+  gogextract = callPackage ../build-support/build-gog-package/gogextract.nix { };
+
   buildMaven = callPackage ../build-support/build-maven.nix {};
 
   castget = callPackage ../applications/networking/feedreaders/castget { };
@@ -468,6 +471,8 @@ with pkgs;
 
   fetchgitLocal = callPackage ../build-support/fetchgitlocal { };
 
+  fetchGOG = callPackage ../build-support/fetchgog { };
+
   fetchmtn = callPackage ../build-support/fetchmtn (config.fetchmtn or {});
 
   fetchMavenArtifact = callPackage ../build-support/fetchmavenartifact { };
@@ -30168,6 +30173,8 @@ with pkgs;
 
   steam-acf = callPackage ../tools/games/steam-acf { };
 
+  stellaris = callPackage ../games/stellaris { };
+
   protontricks = python3Packages.callPackage ../tools/package-management/protontricks {
     winetricks = winetricks.override {
       # Remove default build of wine to reduce closure size.
