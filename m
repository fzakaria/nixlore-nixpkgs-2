From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] around: init at 0.64.51
Date: Thu, 06 Apr 2023 14:21:35 +0000
Message-ID: <225002.patch.666fd91afc80@nixpkgs.nixlore.dev>
In-Reply-To: <225002@nixpkgs.nixlore.dev>
References: <225002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225002/commits/666fd91afc80b0d99782bb2c3bb8f3ef6c3b2c31
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/around/default.nix     | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/around/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/around/default.nix b/pkgs/applications/networking/instant-messengers/around/default.nix
new file mode 100644
index 000000000000..ef1fcbed8183
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/around/default.nix
@@ -0,0 +1,38 @@
+{ fetchurl
+, lib
+, appimageTools
+} :
+
+let
+  name = "around";
+  #when a required update is published, the launcher will fail
+  #and output a line like:
+  #desktopapp:updater Updater state changed:  {"type":"available","version":"0.54.8","downloadProgress":0,"isRequired":true} +118ms
+  version = "0.64.51";
+
+  src = fetchurl {
+    url = "https://downloads.around.co/Around-${version}.AppImage";
+    hash = "sha256-+h621GQx6H7wy+dEWi3RRPXOr7NUvXf9LfP/RXaPdhI=";
+  };
+
+  appimageContents = appimageTools.extract { inherit name src; };
+
+in
+
+appimageTools.wrapType2 {
+  inherit name src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/${name}.desktop \
+      -t $out/share/applications
+    substituteInPlace $out/share/applications/${name}.desktop \
+      --replace 'Exec=AppRun' "Exec=$out/bin/${name}"
+    cp -vr ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  meta = with lib; {
+    description = "Video calls loved by extraordinary teams";
+    homepage = "https://www.around.co/";
+    license = licenses.unfree;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6cb79d651bde..771d42022d23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28284,6 +28284,8 @@ with pkgs;
 
   ascii-image-converter = callPackage ../applications/graphics/ascii-image-converter { };
 
+  around = callPackage ../applications/networking/instant-messengers/around { };
+
   artha = callPackage ../applications/misc/artha { };
 
   atlassian-cli = callPackage ../applications/office/atlassian-cli { };
