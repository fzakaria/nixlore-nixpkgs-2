From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmcl: init at 3.5.3.223
Date: Sun, 02 Oct 2022 14:48:30 +0000
Message-ID: <194081.patch.f99c27e65376@nixpkgs.nixlore.dev>
In-Reply-To: <194081@nixpkgs.nixlore.dev>
References: <194081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194081/commits/f99c27e6537632a01ef85ba145a1fd27c3855b2f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/minecraft/hmcl/default.nix | 62 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/tools/games/minecraft/hmcl/default.nix

diff --git a/pkgs/tools/games/minecraft/hmcl/default.nix b/pkgs/tools/games/minecraft/hmcl/default.nix
new file mode 100644
index 000000000000..38c3d2a9b2c5
--- /dev/null
+++ b/pkgs/tools/games/minecraft/hmcl/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, fetchurl
+, jre
+, imagemagick
+, makeWrapper
+, makeDesktopItem
+, copyDesktopItems
+}:
+
+stdenv.mkDerivation rec {
+  pname = "hmcl";
+  version = "3.5.3.223";
+
+  src = fetchurl {
+    url = "https://github.com/huanghongxun/HMCL/releases/download/v${version}/HMCL-${version}.jar";
+    sha256 = "sha256-8g2FMvAiAKfxJUY0G7wl6d44wOpVsknFHGZ85IkOzFc=";
+  };
+
+  icon = fetchurl {
+    url = "https://github.com/huanghongxun/HMCL/raw/v${version}/HMCLauncher/HMCL/HMCL.ico";
+    sha256 = "sha256-MWp78rP4b39Scz5/gpsjwaJhSu+K9q3S2B2cD/V31MA";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeWrapper copyDesktopItems imagemagick ];
+
+  desktopItems = lib.toList (makeDesktopItem {
+    name = "hmcl";
+    exec = "hmcl";
+    icon = "hmcl";
+    comment = "A Minecraft Launcher which is multi-functional, cross-platform and popular";
+    desktopName = "HMCL";
+    categories = [ "Game" ];
+  });
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/java/hmcl
+    install -Dm644 $src $out/share/java/hmcl/hmcl.jar
+    magick $icon icon.png
+    install -Dm644 icon.png $out/share/icons/hicolor/32x32/apps/hmcl.png
+    makeWrapper ${jre}/bin/java $out/bin/hmcl \
+      --add-flags "-jar $out/share/java/hmcl/hmcl.jar" \
+      --prefix PATH : ${lib.makeBinPath [ jre ]} \
+      --set JAVA_HOME ${jre.home}
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A Minecraft Launcher which is multi-functional, cross-platform and popular";
+    homepage = "https://hmcl.huangyuhui.net";
+    changelog = "https://hmcl.huangyuhui.net/changelog/dev.html";
+    maintainers = with maintainers; [ candyc1oud ];
+    license = licenses.gpl3Only;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    inherit (jre.meta) platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80f7c717a3da..cd898dc37878 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4148,6 +4148,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  hmcl = callPackage ../tools/games/minecraft/hmcl { };
+
   hocr-tools = with python3Packages; toPythonApplication hocr-tools;
 
   home-manager = callPackage ../tools/package-management/home-manager {};
