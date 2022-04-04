From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gramps: 5.1.4 -> 5.1.5
Date: Mon, 04 Apr 2022 20:52:54 +0000
Message-ID: <167234.patch.16a293e2120b@nixpkgs.nixlore.dev>
In-Reply-To: <167234@nixpkgs.nixlore.dev>
References: <167234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167234/commits/16a293e2120b392b14127140d9e03592d91aeb8d
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

migrate from depricated pythonPath
clarify license
added changelog
---
 pkgs/applications/misc/gramps/default.nix | 117 +++++++++++++---------
 pkgs/top-level/all-packages.nix           |   4 +-
 2 files changed, 71 insertions(+), 50 deletions(-)

diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
index 7365d297e3b8..88d5b30c1541 100644
--- a/pkgs/applications/misc/gramps/default.nix
+++ b/pkgs/applications/misc/gramps/default.nix
@@ -1,16 +1,57 @@
-{ lib, fetchFromGitHub, gtk3, pythonPackages, intltool, gexiv2,
-  pango, gobject-introspection, wrapGAppsHook, gettext,
-# Optional packages:
- enableOSM ? true, osm-gps-map, glib-networking,
- enableGraphviz ? true, graphviz,
- enableGhostscript ? true, ghostscript
- }:
+{ lib
+, fetchFromGitHub
+, gtk3
+, buildPythonApplication
+, intltool
+, gexiv2
+, pango
+, gobject-introspection
+, wrapGAppsHook
+, gettext
+, glibcLocales
+, fetchpatch
+  # optional packages:
+, enableOSM ? true
+, osm-gps-map
+, glib-networking
+, enableGraphviz ? true
+, graphviz
+, enableGhostscript ? true
+, ghostscript
+# python packages
+, bsddb3
+, PyICU
+, pygobject3
+, pycairo
+# python test packages
+, jsonschema
+, lxml
+, mock
+}:
 
-let
-  inherit (pythonPackages) python buildPythonApplication;
-in buildPythonApplication rec {
-  version = "5.1.4";
+buildPythonApplication rec {
   pname = "gramps";
+  version = "5.1.5";
+
+  src = fetchFromGitHub {
+    owner = "gramps-project";
+    repo = "gramps";
+    rev = "v${version}";
+    sha256 = "sha256-j5wRnu9cDiLXDEiXtT6EfpsNjJRBgzKfl89OuIYAdm0=";
+  };
+
+  patches = [
+    # fix for running tests with a temporary home - remove next release
+    # https://gramps-project.org/bugs/view.php?id=12577
+    (fetchpatch {
+      url = "https://github.com/gramps-project/gramps/commit/1e95d8a6b5193d655d8caec1e6ab13628ad123db.patch";
+      sha256 = "sha256-2riWB13Yl+tk9+Tuo0YDLoxY2Rc0xrJKfb+ZU7Puzxk=";
+    })
+  ];
+
+  # https://github.com/NixOS/nixpkgs/issues/149812
+  # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
+  strictDeps = false;
 
   nativeBuildInputs = [ wrapGAppsHook intltool gettext ];
   buildInputs = [ gtk3 gobject-introspection pango gexiv2 ]
@@ -21,47 +62,29 @@ in buildPythonApplication rec {
     # Ghostscript support
     ++ lib.optional enableGhostscript ghostscript
   ;
+  propagatedBuildInputs = [ bsddb3 PyICU pygobject3 pycairo ];
+  checkInputs = [ glibcLocales jsonschema lxml mock ];
 
-  src = fetchFromGitHub {
-    owner = "gramps-project";
-    repo = "gramps";
-    rev = "v${version}";
-    sha256 = "00358nzyw686ypqv45imc5k9frcqnhla0hpx9ynna3iy6iz5006x";
-  };
-
-  pythonPath = with pythonPackages; [ bsddb3 PyICU pygobject3 pycairo ];
-
-  # Same installPhase as in buildPythonApplication but without --old-and-unmanageble
-  # install flag.
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/lib/${python.libPrefix}/site-packages"
-
-    export PYTHONPATH="$out/lib/${python.libPrefix}/site-packages:$PYTHONPATH"
-
-    ${python}/bin/${python.executable} setup.py install \
-      --install-lib=$out/lib/${python.libPrefix}/site-packages \
-      --prefix="$out"
-
-    eapth="$out/lib/${python.libPrefix}"/site-packages/easy-install.pth
-    if [ -e "$eapth" ]; then
-        # move colliding easy_install.pth to specifically named one
-        mv "$eapth" $(dirname "$eapth")/${pname}-${version}.pth
-    fi
-
-    rm -f "$out/lib/${python.libPrefix}"/site-packages/site.py*
-
-    runHook postInstall
+  preCheck = ''
+    # $HOME must be prefixed with $TMPDIR in order to skip a specific test
+    # https://github.com/gramps-project/gramps/pull/1347
+    export HOME="$(mktemp -d)"
   '';
 
-  # https://github.com/NixOS/nixpkgs/issues/149812
-  # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
-  strictDeps = false;
+  doCheck = true;
 
   meta = with lib; {
-    description = "Genealogy software";
     homepage = "https://gramps-project.org";
-    license = licenses.gpl2;
+    changelog = "https://github.com/gramps-project/gramps/blob/v${version}/ChangeLog";
+    description = "Genealogy software";
+    longDescription = ''
+      Every person has their own story but they are also part of a collective
+      family history. Gramps gives you the ability to record the many details of
+      an individual's life as well as the complex relationships between various
+      people, places and events. All of your research is kept organized,
+      searchable and as precise as you need it to be.
+    '';
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ jk ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89a75938c830..9a579ca4691f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29069,9 +29069,7 @@ with pkgs;
 
   gphoto2fs = callPackage ../applications/misc/gphoto2/gphotofs.nix { };
 
-  gramps = callPackage ../applications/misc/gramps {
-        pythonPackages = python3Packages;
-  };
+  gramps = python3.pkgs.callPackage ../applications/misc/gramps { };
 
   graphicsmagick = callPackage ../applications/graphics/graphicsmagick { };
   graphicsmagick_q16 = graphicsmagick.override { quantumdepth = 16; };
