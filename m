From: "Nicolas" <novares.x@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skipper: init at 3.2.31.1730
Date: Thu, 01 Oct 2020 05:55:12 +0000
Message-ID: <99233.patch.fc34784b8dc3@nixpkgs.nixlore.dev>
In-Reply-To: <99233@nixpkgs.nixlore.dev>
References: <99233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99233/commits/fc34784b8dc3613add1f15cf0811ba258a9254ef
X-GitHub-Login: NicolasGuilloux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/inventic/skipper.desktop          |  6 ++
 .../applications/editors/inventic/skipper.nix | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 68 insertions(+)
 create mode 100644 pkgs/applications/editors/inventic/skipper.desktop
 create mode 100644 pkgs/applications/editors/inventic/skipper.nix

diff --git a/pkgs/applications/editors/inventic/skipper.desktop b/pkgs/applications/editors/inventic/skipper.desktop
new file mode 100644
index 000000000000..560fd78f2c98
--- /dev/null
+++ b/pkgs/applications/editors/inventic/skipper.desktop
@@ -0,0 +1,6 @@
+[Desktop Entry]
+Name=Skipper
+Exec=
+Icon=
+Type=Application
+Categories=Development;Utility;
diff --git a/pkgs/applications/editors/inventic/skipper.nix b/pkgs/applications/editors/inventic/skipper.nix
new file mode 100644
index 000000000000..113569c98e1d
--- /dev/null
+++ b/pkgs/applications/editors/inventic/skipper.nix
@@ -0,0 +1,60 @@
+{ stdenv, lib, fetchzip, autoPatchelfHook, makeWrapper, unzip,
+boost172, curl, libX11, libpng12, libxml2, libxslt, openssl, postgresql, qt5
+, zlib }:
+
+let
+  desktopFileTemplate = ./skipper.desktop;
+in
+stdenv.mkDerivation rec {
+  pname = "skipper";
+  version = "3.2.31.1730";
+  src = fetchzip {
+    url = "https://downloads.skipper18.com/${version}/Skipper-${version}-Linux-all-64bit.zip";
+    sha256 = "1cddxxsqdsbhrxxz411565bbbn3gddxwk6kc6nq8bdbrcdza51rl";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [ unzip autoPatchelfHook qt5.wrapQtAppsHook makeWrapper ];
+
+  buildInputs = [
+    boost172
+    curl
+    libX11
+    libxml2
+    libxslt
+    openssl
+    postgresql
+    qt5.qtbase
+    qt5.qtscript
+  ];
+
+  runtimeDependencies = [ libpng12 ];
+
+  installPhase = ''
+    mkdir -p $out/lib
+    mv ./libs/libQtitan*.so* $out/lib
+    rm -r ./libs ./bearer ./platforms
+
+    mkdir -p $out/opt
+    chmod +x ./Skipper
+    mv ./* $out/opt
+
+    makeWrapper $out/opt/Skipper $out/bin/skipper \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeDependencies} \
+      ''${qtWrapperArgs[@]}
+
+    mkdir -p $out/share/applications
+    substitute ${desktopFileTemplate} \
+      $out/share/applications/skipper.desktop \
+      --replace "Exec=" "Exec=$out/bin/skipper" \
+      --replace "Icon=" "Icon=$out/opt/Skipper.ico"
+  '';
+
+  meta = with lib; {
+    description = "An ORM framework editor for Doctrine, Symfony, Laravel, etc.";
+    homepage = "https://www.skipper18.com/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ nover ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 365bdfccb248..d9b654790540 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20944,6 +20944,8 @@ in
 
   rhvoice = callPackage ../applications/audio/rhvoice { };
 
+  skipper = callPackage ../applications/editors/inventic/skipper.nix { };
+
   svox = callPackage ../applications/audio/svox { };
 
   giada = callPackage ../applications/audio/giada {};
