From: "Alexandre Macabies" <web+oss@zopieux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upscayl: init at 2.5.1
Date: Fri, 02 Jun 2023 17:53:21 +0000
Message-ID: <235627.patch.866fa94ca656@nixpkgs.nixlore.dev>
In-Reply-To: <235627@nixpkgs.nixlore.dev>
References: <235627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235627/commits/866fa94ca6564c73c0db7e74c7953b6243755516
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/upscayl/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/graphics/upscayl/default.nix

diff --git a/pkgs/applications/graphics/upscayl/default.nix b/pkgs/applications/graphics/upscayl/default.nix
new file mode 100644
index 000000000000..569930721e34
--- /dev/null
+++ b/pkgs/applications/graphics/upscayl/default.nix
@@ -0,0 +1,36 @@
+{ appimageTools, fetchurl, lib }:
+
+let
+  pname = "upscayl";
+  version = "2.5.1";
+  src = fetchurl {
+    url =
+      "https://github.com/upscayl/upscayl/releases/download/v${version}/upscayl-${version}-linux.AppImage";
+    sha256 = "sha256-mAMq7I7oH9BBJeLUT4mGxlh7vPNPwa6JeQUHnGoCgdc=";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+
+in appimageTools.wrapType2 rec {
+  inherit pname version src;
+
+  extraPkgs = pkgs: with pkgs; [ vulkan-headers vulkan-loader ];
+
+  extraInstallCommands = ''
+    mv $out/bin/${pname}-${version} $out/bin/${pname}
+
+    install -Dm644 ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
+    install -Dm644 ${appimageContents}/${pname}.png $out/share/pixmaps/${pname}.png
+
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
+  '';
+
+  meta = {
+    description = "Free, open-source AI image upscaler";
+    homepage = "https://upscayl.github.io";
+    maintainers = with lib.maintainers; [ zopieux ];
+    license = lib.licenses.agpl3;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a119d3dad7d3..25e12e46a578 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13444,6 +13444,8 @@ with pkgs;
 
   upbound = callPackage ../development/tools/upbound { };
 
+  upscayl = callPackage ../applications/graphics/upscayl { };
+
   upterm = callPackage ../tools/misc/upterm { };
 
   upx = callPackage ../tools/compression/upx { };
