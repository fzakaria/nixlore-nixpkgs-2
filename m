From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] portfolio-filemanager: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:17:59 +0000
Message-ID: <179279.patch.032bbe845dd7@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/032bbe845dd73c8031ae50241b9a171526755651
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../portfolio-filemanager/default.nix         | 75 +++++++++++++++++++
 .../misc/portfolio-filemanager/default.nix    | 75 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 76 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/applications/file-managers/portfolio-filemanager/default.nix
 delete mode 100644 pkgs/applications/misc/portfolio-filemanager/default.nix

diff --git a/pkgs/applications/file-managers/portfolio-filemanager/default.nix b/pkgs/applications/file-managers/portfolio-filemanager/default.nix
new file mode 100644
index 000000000000..48039b64fb60
--- /dev/null
+++ b/pkgs/applications/file-managers/portfolio-filemanager/default.nix
@@ -0,0 +1,75 @@
+{ lib
+, python3
+, fetchFromGitHub
+, appstream-glib
+, desktop-file-utils
+, gettext
+, glib
+, gobject-introspection
+, gtk3
+, libhandy
+, librsvg
+, meson
+, ninja
+, pkg-config
+, wrapGAppsHook
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "portfolio";
+  version = "0.9.14";
+
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "tchx84";
+    repo = "Portfolio";
+    rev = "v${version}";
+    hash = "sha256-mrb202ON0B6VlY+U+jN0jJmbT36jQ8krNnuODynaCUA=";
+  };
+
+  postPatch = ''
+    patchShebangs build-aux/meson
+  '';
+
+  nativeBuildInputs = [
+    appstream-glib
+    desktop-file-utils
+    gettext
+    glib
+    gobject-introspection
+    gtk3
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    glib
+    gobject-introspection
+    libhandy
+    librsvg
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pygobject3
+  ];
+
+  checkPhase = ''
+    meson test
+  '';
+
+  postInstall = ''
+    ln -s dev.tchx84.Portfolio "$out/bin/portfolio"
+  '';
+
+  meta = with lib; {
+    description = "A minimalist file manager for those who want to use Linux mobile devices";
+    homepage = "https://github.com/tchx84/Portfolio";
+    changelog = "https://github.com/tchx84/Portfolio/blob/v${version}/CHANGELOG.md";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/applications/misc/portfolio-filemanager/default.nix b/pkgs/applications/misc/portfolio-filemanager/default.nix
deleted file mode 100644
index 48039b64fb60..000000000000
--- a/pkgs/applications/misc/portfolio-filemanager/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{ lib
-, python3
-, fetchFromGitHub
-, appstream-glib
-, desktop-file-utils
-, gettext
-, glib
-, gobject-introspection
-, gtk3
-, libhandy
-, librsvg
-, meson
-, ninja
-, pkg-config
-, wrapGAppsHook
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "portfolio";
-  version = "0.9.14";
-
-  format = "other";
-
-  src = fetchFromGitHub {
-    owner = "tchx84";
-    repo = "Portfolio";
-    rev = "v${version}";
-    hash = "sha256-mrb202ON0B6VlY+U+jN0jJmbT36jQ8krNnuODynaCUA=";
-  };
-
-  postPatch = ''
-    patchShebangs build-aux/meson
-  '';
-
-  nativeBuildInputs = [
-    appstream-glib
-    desktop-file-utils
-    gettext
-    glib
-    gobject-introspection
-    gtk3
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook
-  ];
-
-  buildInputs = [
-    glib
-    gobject-introspection
-    libhandy
-    librsvg
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    pygobject3
-  ];
-
-  checkPhase = ''
-    meson test
-  '';
-
-  postInstall = ''
-    ln -s dev.tchx84.Portfolio "$out/bin/portfolio"
-  '';
-
-  meta = with lib; {
-    description = "A minimalist file manager for those who want to use Linux mobile devices";
-    homepage = "https://github.com/tchx84/Portfolio";
-    changelog = "https://github.com/tchx84/Portfolio/blob/v${version}/CHANGELOG.md";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac42af6f5719..47e37155301e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29309,7 +29309,7 @@ with pkgs;
 
   ponymix = callPackage ../applications/audio/ponymix { };
 
-  portfolio-filemanager = callPackage ../applications/misc/portfolio-filemanager { };
+  portfolio-filemanager = callPackage ../applications/file-managers/portfolio-filemanager { };
 
   pothos = libsForQt5.callPackage ../applications/radio/pothos { };
 
