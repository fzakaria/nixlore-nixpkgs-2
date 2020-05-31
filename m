From: "Imran Hossain" <contact@imranhossa.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everdo: init at 1.3.6
Date: Sun, 31 May 2020 16:35:32 +0000
Message-ID: <89257.patch.9552877d8da9@nixpkgs.nixlore.dev>
In-Reply-To: <89257@nixpkgs.nixlore.dev>
References: <89257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89257/commits/9552877d8da9583cf17b2e84d9f71c00cb6ad553
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/everdo/default.nix | 46 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/applications/office/everdo/default.nix

diff --git a/pkgs/applications/office/everdo/default.nix b/pkgs/applications/office/everdo/default.nix
new file mode 100644
index 000000000000..e08d4e325a51
--- /dev/null
+++ b/pkgs/applications/office/everdo/default.nix
@@ -0,0 +1,46 @@
+{ appimageTools, fetchurl, lib, gsettings-desktop-schemas, gtk3 }:
+
+let
+  pname = "everdo";
+  version = "1.3.6";
+
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url =
+      "https://d11l8siwmn8w36.cloudfront.net/${version}/Everdo-${version}.AppImage";
+    sha256 = "0sq2c939zi0rkhzxmhy1xdsgybw07n5y6wadx0qqc3cyr6lhc6qm";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit name src;
+  };
+in appimageTools.wrapType2 rec {
+  inherit name src;
+
+  profile = ''
+    export LC_ALL=C.UTF-8
+    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
+  '';
+
+  multiPkgs = null; # no 32bit needed
+  extraPkgs = p:
+    (appimageTools.defaultFhsEnvArgs.multiPkgs p)
+    ++ [ p.at-spi2-atk p.at-spi2-core ];
+    extraInstallCommands = ''
+      mv $out/bin/{${name},${pname}}
+      install -m 444 -D ${appimageContents}/everdo.desktop $out/share/applications/everdo.desktop
+      install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/1024x1024/apps/everdo.png \
+        $out/share/icons/hicolor/1024x1024/apps/everdo.png
+      substituteInPlace $out/share/applications/everdo.desktop \
+        --replace 'Exec=AppRun' 'Exec=${pname}'
+    '';
+
+  meta = with lib; {
+    description = "Todo list and Getting Things Done app";
+    homepage = "https://everdo.net";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ i077 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba0bf29fa7b5..9666a4069c13 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10397,6 +10397,8 @@ in
 
   eresi = callPackage ../development/tools/analysis/eresi { };
 
+  everdo = callPackage ../applications/office/everdo { };
+
   evmdis = callPackage ../development/tools/analysis/evmdis { };
 
   eweb = callPackage ../development/tools/literate-programming/eweb { };
