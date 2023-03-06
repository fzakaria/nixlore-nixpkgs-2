From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gradience: init at 0.4.1
Date: Mon, 06 Mar 2023 03:20:00 +0000
Message-ID: <219792.patch.d8a9138b172f@nixpkgs.nixlore.dev>
In-Reply-To: <219792@nixpkgs.nixlore.dev>
References: <219792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219792/commits/d8a9138b172fb5735ae2d32d90933f2f88b7cffa
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gradience/default.nix | 83 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/applications/misc/gradience/default.nix

diff --git a/pkgs/applications/misc/gradience/default.nix b/pkgs/applications/misc/gradience/default.nix
new file mode 100644
index 000000000000..7577cf97defc
--- /dev/null
+++ b/pkgs/applications/misc/gradience/default.nix
@@ -0,0 +1,83 @@
+{ lib
+, fetchFromGitHub
+, python3Packages
+, wrapGAppsHook
+, blueprint-compiler
+, desktop-file-utils
+, gobject-introspection
+, libadwaita
+, libsoup_3
+, libportal-gtk4
+, meson
+, ninja
+, pkg-config
+, sassc
+,
+}:
+let
+  pythonDeps = with python3Packages; [
+    pygobject3
+    anyascii
+    cssutils
+    jinja2
+    lxml
+    material-color-utilities
+    pillow
+    pluggy
+    regex
+    svglib
+    Yapsy
+  ];
+in
+python3Packages.buildPythonApplication rec {
+  pname = "gradience";
+  version = "0.4.1";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "GradienceTeam";
+    repo = "Gradience";
+    rev = version;
+    sha256 = "sha256-xR3wPU0ax9U4995GckC8UGJqrUErd+jS5z3D/jWCdXQ=";
+  };
+
+  nativeBuildInputs =
+    [
+      meson
+      ninja
+      blueprint-compiler
+      desktop-file-utils
+      gobject-introspection
+      libsoup_3
+      pkg-config
+      sassc
+      wrapGAppsHook
+    ]
+    ++ pythonDeps;
+
+  buildInputs = [
+    libadwaita
+    libportal-gtk4
+    libsoup_3
+  ];
+
+  pythonPath = pythonDeps;
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  postFixup = ''
+    wrapPythonProgramsIn "$out/bin" "$out/lib $pythonPath"
+  '';
+
+  meta = with lib; {
+    description = "A tool for customizing Libadwaita applications and the adw-gtk3 theme.";
+    homepage = "https://gradienceteam.github.io/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ getchoo ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c5bedadba5e..3be06c919587 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -805,6 +805,8 @@ with pkgs;
 
   gomi = callPackage ../tools/misc/gomi { };
 
+  gradience = callPackage ../applications/misc/gradience { };
+
   graph-easy = callPackage ../tools/graphics/graph-easy { };
 
   mangal = callPackage ../applications/misc/mangal { };
