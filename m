From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libadwaita: add 1.2.beta
Date: Sat, 06 Aug 2022 14:25:42 +0000
Message-ID: <185417.patch.08ac42839b98@nixpkgs.nixlore.dev>
In-Reply-To: <185417@nixpkgs.nixlore.dev>
References: <185417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185417/commits/08ac42839b98ea38021959a1edd38237691f4a01
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libadwaita/beta.nix | 119 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +
 2 files changed, 123 insertions(+)
 create mode 100644 pkgs/development/libraries/libadwaita/beta.nix

diff --git a/pkgs/development/libraries/libadwaita/beta.nix b/pkgs/development/libraries/libadwaita/beta.nix
new file mode 100644
index 000000000000..a8c511b6f890
--- /dev/null
+++ b/pkgs/development/libraries/libadwaita/beta.nix
@@ -0,0 +1,119 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, docbook-xsl-nons
+, gi-docgen
+, gtk-doc
+, libxml2
+, meson
+, ninja
+, pkg-config
+, sassc
+, vala
+, gobject-introspection
+, fribidi
+, glib
+, gtk4
+, gnome
+, gsettings-desktop-schemas
+, xvfb-run
+, AppKit
+, Foundation
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libadwaita";
+  version = "1.2.beta";
+
+  outputs = [ "out" "dev" "devdoc" ];
+  outputBin = "devdoc"; # demo app
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "libadwaita";
+    rev = version;
+    hash = "sha256-QBblkeNAgfHi5YQxaV9ceqNDyDIGu8d6pvLcT6apm6o=";
+  };
+
+  nativeBuildInputs = [
+    docbook-xsl-nons
+    gi-docgen
+    gtk-doc
+    libxml2 # for xmllint
+    meson
+    ninja
+    pkg-config
+    sassc
+    vala
+  ];
+
+  mesonFlags = [
+    "-Dgtk_doc=true"
+  ] ++ lib.optionals (!doCheck) [
+    "-Dtests=false"
+  ];
+
+  buildInputs = [
+    fribidi
+    gobject-introspection
+  ] ++ lib.optionals stdenv.isDarwin [
+    AppKit
+    Foundation
+  ];
+
+  propagatedBuildInputs = [
+    gtk4
+  ];
+
+  checkInputs = [
+    gnome.adwaita-icon-theme
+  ] ++ lib.optionals (!stdenv.isDarwin) [
+    xvfb-run
+  ];
+
+  # Tests had to be disabled on Darwin because they fail with the same error as https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=264947 on Hydra:
+  #
+  # In file included from ../tests/test-style-manager.c:10:
+  # ../src/adw-settings-private.h:16:10: fatal error: 'adw-enums-private.h' file not found
+  doCheck = !stdenv.isDarwin;
+
+  checkPhase = ''
+    runHook preCheck
+
+    testEnvironment=(
+      # Disable portal since we cannot run it in tests.
+      ADW_DISABLE_PORTAL=1
+
+      # AdwSettings needs to be initialized from “org.gnome.desktop.interface” GSettings schema when portal is not used for color scheme.
+      # It will not actually be used since the “color-scheme” key will only have been introduced in GNOME 42, falling back to detecting theme name.
+      # See adw_settings_constructed function in https://gitlab.gnome.org/GNOME/libadwaita/commit/60ec69f0a5d49cad8a6d79e4ecefd06dc6e3db12
+      "XDG_DATA_DIRS=${glib.getSchemaDataDirPath gsettings-desktop-schemas}"
+
+      # Tests need a cache directory
+      "HOME=$TMPDIR"
+    )
+    env "''${testEnvironment[@]}" ${lib.optionalString (!stdenv.isDarwin) "xvfb-run"} \
+      meson test --print-errorlogs
+
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    mv $out/share/{doc,gtk-doc}
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = pname;
+    };
+  };
+
+  meta = with lib; {
+    description = "Library to help with developing UI for mobile devices using GTK/GNOME";
+    homepage = "https://gitlab.gnome.org/GNOME/libadwaita";
+    license = licenses.lgpl21Plus;
+    maintainers = teams.gnome.members ++ (with maintainers; [ dotlambda ]);
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aac309c23b2c..19bf9c54a6f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18692,6 +18692,10 @@ with pkgs;
     inherit (pkgs.darwin.apple_sdk.frameworks) AppKit Foundation;
   };
 
+  libadwaita-beta = callPackage ../development/libraries/libadwaita/beta.nix {
+    inherit (pkgs.darwin.apple_sdk.frameworks) AppKit Foundation;
+  };
+
   libaec = callPackage ../development/libraries/libaec { };
 
   libagar = callPackage ../development/libraries/libagar { };
