From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anytype-legacy: init at 0.31.8
Date: Thu, 15 Jun 2023 16:52:28 +0000
Message-ID: <237955.patch.6b6e151cabf8@nixpkgs.nixlore.dev>
In-Reply-To: <237955@nixpkgs.nixlore.dev>
References: <237955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237955/commits/6b6e151cabf867290cdb336070035df749764c72
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/anytype/legacy.nix | 35 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  1 +
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/misc/anytype/legacy.nix

diff --git a/pkgs/applications/misc/anytype/legacy.nix b/pkgs/applications/misc/anytype/legacy.nix
new file mode 100644
index 000000000000..dccb8abf30e8
--- /dev/null
+++ b/pkgs/applications/misc/anytype/legacy.nix
@@ -0,0 +1,35 @@
+{ lib, fetchurl, appimageTools }:
+
+let
+  pname = "anytype";
+  version = "0.31.8";
+  src = fetchurl {
+    url = "https://at9412003.fra1.digitaloceanspaces.com/Anytype-${version}.AppImage";
+    name = "Anytype-${version}.AppImage";
+    sha256 = "sha256-Ypz+tPUuqj+3wjWo/0eyTZ8oK+HffByEe+IYRQzCdUM=";
+  };
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs)
+    ++ [ pkgs.libsecret ];
+
+  extraInstallCommands = ''
+    mv $out/bin/${pname}-${version} $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/anytype2.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/anytype2.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/0x0/apps/anytype2.png \
+      $out/share/icons/hicolor/512x512/apps/anytype2.png
+  '';
+
+  meta = with lib; {
+    description = "P2P note-taking tool";
+    homepage = "https://anytype.io/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ bbigras ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05d33472cf76..b195aa07b102 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29458,6 +29458,7 @@ with pkgs;
   };
 
   anytype = callPackage ../applications/misc/anytype { };
+  anytype-legacy = callPackage ../applications/misc/anytype/legacy.nix { };
 
   ao = libfive;
 
