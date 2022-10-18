From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] komikku: init at 1.9.0
Date: Tue, 18 Oct 2022 07:26:51 +0000
Message-ID: <196550.patch.32578801125f@nixpkgs.nixlore.dev>
In-Reply-To: <196550@nixpkgs.nixlore.dev>
References: <196550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196550/commits/32578801125fa9cf23fad337a6d4e23725ad4c93
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/komikku/default.nix | 103 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |   2 +
 2 files changed, 105 insertions(+)
 create mode 100644 pkgs/applications/misc/komikku/default.nix

diff --git a/pkgs/applications/misc/komikku/default.nix b/pkgs/applications/misc/komikku/default.nix
new file mode 100644
index 000000000000..b277e699b252
--- /dev/null
+++ b/pkgs/applications/misc/komikku/default.nix
@@ -0,0 +1,103 @@
+{ lib
+, fetchFromGitLab
+, desktop-file-utils
+, gettext
+, glib
+, gobject-introspection
+, gtk4
+, libadwaita
+, libnotify
+, webkitgtk_5_0
+, meson
+, ninja
+, pkg-config
+, python3
+, wrapGAppsHook4
+, nix-update-script
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "komikku";
+  version = "1.9.0";
+
+  format = "other";
+
+  src = fetchFromGitLab {
+    owner = "valos";
+    repo = "Komikku";
+    rev = "v${version}";
+    sha256 = "sha256-UFam3C9jZNuJvTlccyUvhp4z624hPByPhX7cPROv528=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    gettext
+    glib # for glib-compile-resources
+    desktop-file-utils
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+    libnotify
+    webkitgtk_5_0
+    gobject-introspection
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pygobject3
+    beautifulsoup4
+    brotli
+    cloudscraper
+    dateparser
+    emoji
+    keyring
+    lxml
+    python-magic
+    natsort
+    pillow
+    pure-protobuf
+    rarfile
+    unidecode
+  ];
+
+  checkInputs = with python3.pkgs; [
+    pytestCheckHook
+    pytest-steps
+  ];
+
+  # Tests require network
+  doCheck = false;
+
+  # Prevent double wrapping.
+  dontWrapGApps = true;
+
+  preCheck = ''
+    # Step out of Meson’s build directory.
+    cd ..
+  '';
+
+  preFixup = ''
+    makeWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+    )
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      attrPath = "komikku";
+    };
+  };
+
+  meta = with lib; {
+    description = "Manga reader for GNOME";
+    homepage = "https://valos.gitlab.io/Komikku/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32a484db713a..1486a141e1bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37278,6 +37278,8 @@ with pkgs;
 
   kmon = callPackage ../tools/system/kmon { };
 
+  komikku = callPackage ../applications/misc/komikku { };
+
   kompose = callPackage ../applications/networking/cluster/kompose { };
 
   kompute = callPackage ../development/libraries/kompute { };
