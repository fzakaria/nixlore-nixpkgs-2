From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smile: init at 2.8.1
Date: Thu, 01 Jun 2023 08:59:37 +0000
Message-ID: <235355.patch.57452d93049a@nixpkgs.nixlore.dev>
In-Reply-To: <235355@nixpkgs.nixlore.dev>
References: <235355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235355/commits/57452d93049a9e6961c9dca6a3093b4687f7fb40
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smile/package.nix | 77 +++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/sm/smile/package.nix

diff --git a/pkgs/by-name/sm/smile/package.nix b/pkgs/by-name/sm/smile/package.nix
new file mode 100644
index 000000000000..c813d93b788f
--- /dev/null
+++ b/pkgs/by-name/sm/smile/package.nix
@@ -0,0 +1,77 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, meson
+, ninja
+, appstream-glib
+, desktop-file-utils
+, gettext
+, glib
+, libwnck
+, libadwaita
+, wrapGAppsHook4
+, pkg-config
+, python3Packages
+, gobject-introspection
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "smile";
+  version = "2.8.1";
+
+  src = fetchFromGitHub {
+    owner = "mijorus";
+    repo = pname;
+    rev = version;
+    hash = "sha256-yHWFG587qNij61Ul0z/Tn7HGN8dBBNQL4e0PvjA06js=";
+  };
+
+  format = "other";
+
+  postPatch = ''
+    chmod +x ./build-aux/meson/postinstall.py
+    patchShebangs ./build-aux/meson/postinstall.py
+    substituteInPlace ./build-aux/meson/postinstall.py \
+      --replace "gtk-update-icon-cache" "gtk4-update-icon-cache"
+  '';
+
+  nativeBuildInputs = [
+    gettext
+    desktop-file-utils
+    appstream-glib
+    meson
+    ninja
+    pkg-config
+    glib
+    wrapGAppsHook4
+  ];
+
+  propagatedNativeBuildInputs = [
+    gobject-introspection
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    pygobject3
+    manimpango
+    dbus-python
+  ];
+
+  buildInputs = [
+    libwnck
+    libadwaita
+  ];
+
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = with lib; {
+    homepage = "https://smile.mijorus.it";
+    description = "Emoji picker with custom tabs support and localization";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ foo-dogsquared ];
+    mainProgram = "smile";
+    platforms = platforms.linux;
+  };
+}
