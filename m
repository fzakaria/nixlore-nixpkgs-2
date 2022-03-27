From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parsec: init at ???
Date: Sun, 27 Mar 2022 14:37:45 +0000
Message-ID: <165954.patch.954cbcace9c4@nixpkgs.nixlore.dev>
In-Reply-To: <165954@nixpkgs.nixlore.dev>
References: <165954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165954/commits/954cbcace9c433d15cd8bfe7aa38911563ae91cd
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/applications/misc/parsec/default.nix | 64 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/applications/misc/parsec/default.nix

diff --git a/pkgs/applications/misc/parsec/default.nix b/pkgs/applications/misc/parsec/default.nix
new file mode 100644
index 000000000000..43e9c4b5cdaa
--- /dev/null
+++ b/pkgs/applications/misc/parsec/default.nix
@@ -0,0 +1,64 @@
+{ stdenv
+, lib
+, buildFHSUserEnv
+, parsecDrv ? null
+, dpkg
+, fetchurl
+}:
+
+let
+  parsecDrvUsed = if parsecDrv != null then parsecDrv else stdenv.mkDerivation rec {
+    name = "parsec-extracted";
+    src = fetchurl {
+      url = "https://builds.parsecgaming.com/package/parsec-linux.deb"; # Can't seem to find a link to a specific version, hopefully this wont change invalidating the derivation.
+      sha256 = "1hfdzjd8qiksv336m4s4ban004vhv00cv2j461gc6zrp37s0fwhc";
+    };
+
+    unpackPhase = "dpkg-deb -x ${src} .";
+
+    nativeBuildInputs = [
+      dpkg
+    ];
+
+    installPhase = ''
+      mkdir $out
+      cp -r ./usr/* $out
+    '';
+  };
+  fhs = buildFHSUserEnv {
+    name = "parsecd";
+
+    targetPkgs = pkgs: with pkgs; [
+      alsaLib
+      dbus
+      libGL
+      libglvnd
+      libpulseaudio
+      libva.out
+      openssl
+      udev
+      xorg.libX11
+      xorg.libXcursor
+      xorg.libXi
+    ];
+    runScript = "${parsecDrvUsed}/bin/parsecd";
+  };
+in stdenv.mkDerivation {
+  pname = "parsec";
+  version = "1.0"; # Can't seem to find versioning upstream?
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir $out/{share,bin} -p
+    cp -r ${parsecDrvUsed}/share/{applications,icons} $out/share
+    ln -s ${fhs}/bin/parsecd $out/bin/parsecd
+  '';
+  meta = with lib; {
+    homepage = "https://parsecgaming.com/";
+    description = "Remote streaming service client";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ lucasew ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5312c987727..8fd3fde370a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27777,6 +27777,8 @@ with pkgs;
 
   ncmpcpp = callPackage ../applications/audio/ncmpcpp { };
 
+  parsec = callPackage ../applications/misc/parsec { };
+
   pragha = libsForQt5.callPackage ../applications/audio/pragha { };
 
   rofi-mpd = callPackage ../applications/audio/rofi-mpd { };
