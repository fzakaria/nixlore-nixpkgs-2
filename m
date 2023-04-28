From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samacsys-library-loader: init at 0.3.1
Date: Fri, 28 Apr 2023 22:01:17 +0000
Message-ID: <228806.patch.fb705358bc1b@nixpkgs.nixlore.dev>
In-Reply-To: <228806@nixpkgs.nixlore.dev>
References: <228806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228806/commits/fb705358bc1b2fd68e6602ebf676bfa171beed84
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../samacsys-library-loader/default.nix       | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/applications/science/electronics/samacsys-library-loader/default.nix

diff --git a/pkgs/applications/science/electronics/samacsys-library-loader/default.nix b/pkgs/applications/science/electronics/samacsys-library-loader/default.nix
new file mode 100644
index 000000000000..81abc16caac0
--- /dev/null
+++ b/pkgs/applications/science/electronics/samacsys-library-loader/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, rustPlatform
+, pkg-config
+, cairo
+, gtk3
+, glib
+, which
+, wrapGAppsHook
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "samacsys-library-loader";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "olback";
+    repo = "library-loader";
+    rev = version;
+    sha256 = "sha256-NUWLfP2+qAH2Y8Wj8ifL8MJrI8XCIeovp9wN2VEgZeU=";
+    leaveDotGit = true;
+  };
+
+  cargoSha256 = "sha256:0cc2azymki7phbdj6jk2yfhspifvszq3czh34iqm74lnm09xr27f";
+
+  nativeBuildInputs = [
+    pkg-config
+    which
+    glib.dev
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    cairo
+    gtk3
+    glib
+  ];
+
+  postInstall = ''
+    install -m 444 -D $src/ll-gui/library-loader-gui.desktop \
+      $out/share/applications/${pname}.desktop
+
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Icon=/usr/share/icons/hicolor/scalable/apps/net.olback.LibraryLoader.svg' 'Icon=${pname}' \
+      --replace 'Exec=library-loader-gui' "Exec=$out/bin/library-loader-gui"
+
+    install -m 444 -D $src/ll-gui/assets/library-loader-icon.svg \
+      $out/share/icons/hicolor/scalable/apps/${pname}.svg
+  '';
+
+  meta = with lib; {
+    description = "Unofficial Samacsys PCB Part Library Loader for ECAD";
+    homepage = "https://github.com/olback/library-loader";
+    license = licenses.agpl3;
+    maintainers = [ maintainers.stargate01 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 041a4ab2a9aa..6cc9c760f23f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37866,6 +37866,8 @@ with pkgs;
 
   qucs-s = callPackage ../applications/science/electronics/qucs-s { };
 
+  samacsys-library-loader = callPackage ../applications/science/electronics/samacsys-library-loader { };
+
   xcircuit = callPackage ../applications/science/electronics/xcircuit { };
 
   xoscope = callPackage ../applications/science/electronics/xoscope { };
