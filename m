From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/29] xfce4-dockbarx-plugin: reorder
Date: Sun, 31 Jan 2021 05:50:34 +0000
Message-ID: <111394.patch.ab06afe57ac7@nixpkgs.nixlore.dev>
In-Reply-To: <111394@nixpkgs.nixlore.dev>
References: <111394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111394/commits/ab06afe57ac751e554798ee156f3baf83d64ac6f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/default.nix                |  2 +-
 .../panel-plugins/xfce4-dockbarx-plugin.nix   | 41 -------------------
 .../xfce4-dockbarx-plugin/default.nix         | 41 +++++++++++++++++++
 3 files changed, 42 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin.nix
 create mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix

diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index cba9718675b5..b98fe8adc8e3 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -114,7 +114,7 @@ lib.makeScope pkgs.newScope (self: with self; {
 
   xfce4-datetime-plugin = callPackage ./panel-plugins/xfce4-datetime-plugin { };
 
-  xfce4-dockbarx-plugin = callPackage ./panel-plugins/xfce4-dockbarx-plugin.nix { };
+  xfce4-dockbarx-plugin = callPackage ./panel-plugins/xfce4-dockbarx-plugin { };
 
   xfce4-embed-plugin = callPackage ./panel-plugins/xfce4-embed-plugin.nix { };
 
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin.nix
deleted file mode 100644
index e64d6fbae511..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib, stdenv, pkg-config, fetchFromGitHub, python2, bash, vala_0_46
-, dockbarx, gtk2, xfce, pythonPackages, wafHook }:
-
-stdenv.mkDerivation rec {
-  pname = "xfce4-dockbarx-plugin";
-  version = "${ver}-${rev}";
-  ver = "0.5";
-  rev = "a2dcb66";
-
-  src = fetchFromGitHub {
-    owner = "TiZ-EX1";
-    repo = "xfce4-dockbarx-plugin";
-    rev = rev;
-    sha256 = "1f75iwlshnif60x0qqdqw5ffng2m4f4zp0ijkrbjz83wm73nsxfx";
-  };
-
-  pythonPath = [ dockbarx ];
-
-  nativeBuildInputs = [ pkg-config wafHook ];
-  buildInputs = [ python2 vala_0_46 gtk2 pythonPackages.wrapPython ]
-    ++ (with xfce; [ libxfce4util xfce4-panel xfconf xfce4-dev-tools ])
-    ++ pythonPath;
-
-  postPatch = ''
-    substituteInPlace wscript           --replace /usr/share/            "\''${PREFIX}/share/"
-    substituteInPlace src/dockbarx.vala --replace /usr/share/            $out/share/
-    substituteInPlace src/dockbarx.vala --replace '/usr/bin/env python2' ${bash}/bin/bash
-  '';
-
-  postFixup = ''
-    wrapPythonProgramsIn "$out/share/xfce4/panel/plugins" "$out $pythonPath"
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/TiZ-EX1/xfce4-dockbarx-plugin";
-    description = "A plugins to embed DockbarX into xfce4-panel";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.volth ];
-  };
-}
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix
new file mode 100644
index 000000000000..e64d6fbae511
--- /dev/null
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-dockbarx-plugin/default.nix
@@ -0,0 +1,41 @@
+{ lib, stdenv, pkg-config, fetchFromGitHub, python2, bash, vala_0_46
+, dockbarx, gtk2, xfce, pythonPackages, wafHook }:
+
+stdenv.mkDerivation rec {
+  pname = "xfce4-dockbarx-plugin";
+  version = "${ver}-${rev}";
+  ver = "0.5";
+  rev = "a2dcb66";
+
+  src = fetchFromGitHub {
+    owner = "TiZ-EX1";
+    repo = "xfce4-dockbarx-plugin";
+    rev = rev;
+    sha256 = "1f75iwlshnif60x0qqdqw5ffng2m4f4zp0ijkrbjz83wm73nsxfx";
+  };
+
+  pythonPath = [ dockbarx ];
+
+  nativeBuildInputs = [ pkg-config wafHook ];
+  buildInputs = [ python2 vala_0_46 gtk2 pythonPackages.wrapPython ]
+    ++ (with xfce; [ libxfce4util xfce4-panel xfconf xfce4-dev-tools ])
+    ++ pythonPath;
+
+  postPatch = ''
+    substituteInPlace wscript           --replace /usr/share/            "\''${PREFIX}/share/"
+    substituteInPlace src/dockbarx.vala --replace /usr/share/            $out/share/
+    substituteInPlace src/dockbarx.vala --replace '/usr/bin/env python2' ${bash}/bin/bash
+  '';
+
+  postFixup = ''
+    wrapPythonProgramsIn "$out/share/xfce4/panel/plugins" "$out $pythonPath"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/TiZ-EX1/xfce4-dockbarx-plugin";
+    description = "A plugins to embed DockbarX into xfce4-panel";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.volth ];
+  };
+}
