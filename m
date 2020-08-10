From: "Alexandre Peyroux" <alex@px.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] molotov: init at 4.2.2
Date: Mon, 10 Aug 2020 21:43:04 +0000
Message-ID: <95116.patch.3dd36937d9ab@nixpkgs.nixlore.dev>
In-Reply-To: <95116@nixpkgs.nixlore.dev>
References: <95116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95116/commits/3dd36937d9abeeedcac2222dfabc91e7ae780e52
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/molotov/default.nix | 35 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/video/molotov/default.nix

diff --git a/pkgs/applications/video/molotov/default.nix b/pkgs/applications/video/molotov/default.nix
new file mode 100644
index 000000000000..403919c06615
--- /dev/null
+++ b/pkgs/applications/video/molotov/default.nix
@@ -0,0 +1,35 @@
+{ lib, fetchurl, appimageTools }:
+
+let
+  pname = "molotov";
+  version = "4.2.2";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "http://desktop-auto-upgrade.molotov.tv/linux/${version}/molotov.AppImage";
+    sha256 = "00p8srf4yswbihlsi3s7kfkav02h902yvrq99wys11is63n01x8z";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit name src; };
+in  appimageTools.wrapType2 {
+  inherit name src;
+
+  extraInstallCommands = ''
+    mv $out/bin/${name} $out/bin/${pname}
+    install -m 444 -D \
+      ${appimageContents}/${pname}.desktop \
+      $out/share/applications/${pname}.desktop
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  meta = with lib; {
+    description = "A french TV wrapper and on-demand provider.";
+    homepage = "https://www.molotov.tv";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ apeyroux ];
+    platforms = [ "x86_64-linux" ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f697e9cfda06..0988b2b941a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20182,6 +20182,8 @@ in
 
   moe =  callPackage ../applications/editors/moe { };
 
+  molotov = callPackage ../applications/video/molotov { };
+
   multibootusb = qt5.callPackage ../applications/misc/multibootusb {};
 
   praat = callPackage ../applications/audio/praat { };
