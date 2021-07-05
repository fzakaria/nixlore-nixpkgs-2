From: =?utf-8?q?Niels_Kristian_Lysh=C3=B8j_Jensen?= <n@nk.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] protonvpn-gui-official: init at 1.0.1
Date: Mon, 05 Jul 2021 15:45:17 +0000
Message-ID: <129333.patch.ce1fba349ac0@nixpkgs.nixlore.dev>
In-Reply-To: <129333@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333/commits/ce1fba349ac066a75663f6bd863996301744bc5e
X-GitHub-Login: NKJe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../protonvpn-gui-official/default.nix        | 64 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/applications/networking/protonvpn-gui-official/default.nix

diff --git a/pkgs/applications/networking/protonvpn-gui-official/default.nix b/pkgs/applications/networking/protonvpn-gui-official/default.nix
new file mode 100644
index 000000000000..c793361573af
--- /dev/null
+++ b/pkgs/applications/networking/protonvpn-gui-official/default.nix
@@ -0,0 +1,64 @@
+{ lib
+, python3Packages
+, fetchFromGitHub
+, wrapGAppsHook
+, gobject-introspection
+, imagemagick
+, gtk3
+, withIndicator ? true
+, libappindicator-gtk3
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "protonvpn-linux-gui-official";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "ProtonVPN";
+    repo = "linux-app";
+    rev = version;
+    sha256 = "081f7bdbi1j3nkm0kf3flpaj0xvfwgnn0svbqpqgnqc1bjycag5y";
+  };
+
+  nativeBuildInputs = [ wrapGAppsHook gobject-introspection imagemagick ];
+
+  buildInputs = [ gtk3 ]
+    ++ lib.optionals withIndicator [ libappindicator-gtk3 ];
+
+  propagatedBuildInputs = with python3Packages; [
+    protonvpn-nm-lib
+    pygobject3
+    psutil
+  ];
+
+  strictDeps = false;
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  # Fails loading tests even though project has no tests
+  # Disabled until tests are added upstream
+  doCheck = false;
+
+  postInstall = ''
+    mkdir -p $out/share/applications
+    cp protonvpn.desktop $out/share/applications
+
+    for size in 16 32 48 64 72 96 128 192 512 1024; do
+      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+      convert -resize "$size"x"$size" \
+        protonvpn_gui/assets/icons/protonvpn-logo.png \
+        $out/share/icons/hicolor/"$size"x"$size"/apps/protonvpn-logo.png
+    done
+  '';
+
+  meta = with lib; {
+    description = "ProtonVPN Linux App";
+    homepage = "https://github.com/ProtonVPN/linux-app";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ nkje ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f83ee79e235b..8de53579d6c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26443,6 +26443,8 @@ in
 
   protonvpn-gui = callPackage ../applications/networking/protonvpn-gui { };
 
+  protonvpn-gui-official = callPackage ../applications/networking/protonvpn-gui-official { };
+
   ps2client = callPackage ../applications/networking/ps2client { };
 
   psi = libsForQt5.callPackage ../applications/networking/instant-messengers/psi { };
