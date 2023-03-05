From: "Gokul Swaminathan" <gokulswamilive@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.xfce4-wavelan-plugin: init at 0.6.3
Date: Sun, 05 Mar 2023 04:41:08 +0000
Message-ID: <219639.patch.084535bfb815@nixpkgs.nixlore.dev>
In-Reply-To: <219639@nixpkgs.nixlore.dev>
References: <219639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219639/commits/084535bfb815361033e75dc4d0b5cf6bf0fabe91
X-GitHub-Login: chxp82q
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/default.nix                |  2 +
 .../xfce4-wavelan-plugin/default.nix          | 46 +++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-wavelan-plugin/default.nix

diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 5dc21338a72c..e46072d1a8e0 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -161,6 +161,8 @@ makeScopeWithSplicing
 
       xfce4-xkb-plugin = callPackage ./panel-plugins/xfce4-xkb-plugin { };
 
+      xfce4-wavelan-plugin = callPackage ./panel-plugins/xfce4-wavelan-plugin { };
+
       xfce4-weather-plugin = callPackage ./panel-plugins/xfce4-weather-plugin { };
 
       xfce4-whiskermenu-plugin = callPackage ./panel-plugins/xfce4-whiskermenu-plugin { };
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-wavelan-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-wavelan-plugin/default.nix
new file mode 100644
index 000000000000..41cb1908b513
--- /dev/null
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-wavelan-plugin/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchurl
+, pkg-config
+, intltool
+, xfce4-panel
+, libxfce4ui
+, xfconf
+, gitUpdater
+}:
+
+let
+  category = "panel-plugins";
+in stdenv.mkDerivation rec {
+  pname  = "xfce4-wavelan-plugin";
+  version = "0.6.3";
+
+  src = fetchurl {
+    url = "mirror://xfce/src/${category}/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-YcDC9Wy3CHLUA7dw3XY0nfn/JMDb6QXuG0+RPDTY9ys=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+  ];
+
+  buildInputs = [
+    libxfce4ui
+    xfce4-panel
+    xfconf
+  ];
+
+  passthru.updateScript = gitUpdater {
+    url = "https://gitlab.xfce.org/panel-plugins/${pname}";
+    rev-prefix = "${pname}-";
+  };
+
+  meta = with lib; {
+    homepage = "https://docs.xfce.org/panel-plugins/xfce4-wavelan-plugin";
+    description = "Display stats from a wireless LAN interface in the Xfce panel";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ] ++ teams.xfce.members;
+  };
+}
