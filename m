From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] athens: init at 2.0.0-beta.3
Date: Tue, 30 Nov 2021 15:45:40 +0000
Message-ID: <148026.patch.2cd44864e37e@nixpkgs.nixlore.dev>
In-Reply-To: <148026@nixpkgs.nixlore.dev>
References: <148026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148026/commits/2cd44864e37ecb1dc4d1f78eec01adb1c7132630
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/applications/misc/athens/default.nix | 33 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/misc/athens/default.nix

diff --git a/pkgs/applications/misc/athens/default.nix b/pkgs/applications/misc/athens/default.nix
new file mode 100644
index 000000000000..e72cc178d3a3
--- /dev/null
+++ b/pkgs/applications/misc/athens/default.nix
@@ -0,0 +1,33 @@
+{ lib, fetchurl, appimageTools }:
+
+let
+  pname = "athens";
+  version = "2.0.0-beta.3";
+
+  src = fetchurl {
+    url = "https://github.com/athensresearch/athens/releases/download/v${version}/Athens-${version}.AppImage";
+    name = "Athens-${version}.AppImage";
+    sha256 = "sha256-2uw2ZGdUQLST+4fqDv/mrDKFuUhv543oZsDKkYFefrA=";
+  };
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    mv $out/bin/${pname}-${version} $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/athens.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/athens.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/0x0/apps/athens.png \
+      -t $out/share/icons/hicolor/512x512/apps
+  '';
+
+  meta = with lib; {
+    description = "Open-source knowledge graph";
+    homepage = "https://github.com/athensresearch/athens";
+    license = licenses.epl10;
+    maintainers = with maintainers; [ bbigras ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f65cbdb60fc3..c11e9d21f9d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24072,6 +24072,8 @@ with pkgs;
 
   artha = callPackage ../applications/misc/artha { };
 
+  athens = callPackage ../applications/misc/athens { };
+
   atlassian-cli = callPackage ../applications/office/atlassian-cli { };
 
   atomEnv = callPackage ../applications/editors/atom/env.nix {
