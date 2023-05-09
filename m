From: "Krutonium" <PFCKrutonium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] New Package: steam-gyro-for-cemuhook
Date: Tue, 09 May 2023 08:34:07 +0000
Message-ID: <230833.patch.023f764b77ce@nixpkgs.nixlore.dev>
In-Reply-To: <230833@nixpkgs.nixlore.dev>
References: <230833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230833/commits/023f764b77ce14892190d365b3224f94a1fe79c1
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/steam-gyro-for-cemuhook/default.nix  | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/misc/steam-gyro-for-cemuhook/default.nix

diff --git a/pkgs/applications/misc/steam-gyro-for-cemuhook/default.nix b/pkgs/applications/misc/steam-gyro-for-cemuhook/default.nix
new file mode 100644
index 000000000000..ce56eaae626c
--- /dev/null
+++ b/pkgs/applications/misc/steam-gyro-for-cemuhook/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, fetchurl
+, appimageTools
+}:
+
+let
+  pname = "steam-gyro-for-cemuhook";
+  version = "1.4.2";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/FrogTheFrog/steam-gyro-for-cemuhook/releases/download/${version}/steam-gyro-for-cemuhook-${version}.AppImage";
+    sha256 = "sha256-OjuJUDeuKm4qTkv9MpLV6Az7SpQjYwliKLsTsbgD9lg=";
+  };
+  appimageContents = appimageTools.extract { inherit name src; };
+
+in
+appimageTools.wrapType2 {
+  inherit name src;
+  extraInstallCommands = ''
+    mv $out/bin/${name} $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/steam-gyro-for-cemuhook.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/steam-gyro-for-cemuhook.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  meta = with lib; {
+    description = "Steam Gyro for Cemuhook is an application that enables Gyro controls for various emulators with the Steam Controller";
+    homepage = "https://github.com/FrogTheFrog/steam-gyro-for-cemuhook";
+    license = licenses.mit;
+    maintainers = with maintainers; [ krutonium ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 218711f3c596..2f299bb4929e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36765,6 +36765,8 @@ with pkgs;
 
   steam-acf = callPackage ../tools/games/steam-acf { };
 
+  steam-gyro-for-cemuhook = callPackage ../applications/misc/steam-gyro-for-cemuhook { };
+
   protontricks = python3Packages.callPackage ../tools/package-management/protontricks {
     inherit winetricks steam-run yad;
   };
