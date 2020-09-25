From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dust3d: init at 1.0.0-rc.6
Date: Fri, 25 Sep 2020 21:18:58 +0000
Message-ID: <98802.patch.5f9d8140e804@nixpkgs.nixlore.dev>
In-Reply-To: <98802@nixpkgs.nixlore.dev>
References: <98802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98802/commits/5f9d8140e804a6afbbdeedd1f6b3066db4cd0e69
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dust3d/default.nix | 37 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/misc/dust3d/default.nix

diff --git a/pkgs/applications/misc/dust3d/default.nix b/pkgs/applications/misc/dust3d/default.nix
new file mode 100644
index 000000000000..6299e1d7b97e
--- /dev/null
+++ b/pkgs/applications/misc/dust3d/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, fetchurl
+, appimageTools
+}:
+
+let
+  pname = "dust3d";
+  version = "1.0.0-rc.6";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/huxingyi/dust3d/releases/download/${version}/dust3d-${version}.AppImage";
+    sha256 = "035mdm8dg6hknnadh5vc58hkwmzgvq5pp6ysib2n9a65sbgsg7xd";
+    name="${name}.AppImage";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit name src;
+  };
+
+in appimageTools.wrapType2 {
+  inherit name src;
+
+  extraInstallCommands = ''
+    mv $out/bin/${name} $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/dust3d.desktop $out/share/applications/dust3d.desktop
+    install -m 444 -D ${appimageContents}/dust3d.png \
+      $out/share/icons/hicolor/250x250/apps/dust3d.png
+  '';
+
+  meta = with lib; {
+    description = "Cross-platform open-source modeling software";
+    homepage = "https://dust3d.org/";
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c78db798c4de..c51e72e58ad9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20244,6 +20244,8 @@ in
 
   dunst = callPackage ../applications/misc/dunst { };
 
+  dust3d = callPackage ../applications/misc/dust3d { };
+
   du-dust = callPackage ../tools/misc/dust { };
 
   devede = callPackage ../applications/video/devede { };
