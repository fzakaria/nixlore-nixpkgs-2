From: =?utf-8?q?Lars_M=C3=BChmel?= <larsmuehmel@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] turtle: init at 0.6
Date: Sun, 24 Sep 2023 09:57:06 +0000
Message-ID: <257062.patch.096980bd879c@nixpkgs.nixlore.dev>
In-Reply-To: <257062@nixpkgs.nixlore.dev>
References: <257062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257062/commits/096980bd879c38edd948afcdb25715c2a9f8cc4f
X-GitHub-Login: BurNiinTRee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turtle/package.nix | 73 ++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/tu/turtle/package.nix

diff --git a/pkgs/by-name/tu/turtle/package.nix b/pkgs/by-name/tu/turtle/package.nix
new file mode 100644
index 000000000000..d183b39addf7
--- /dev/null
+++ b/pkgs/by-name/tu/turtle/package.nix
@@ -0,0 +1,73 @@
+{ lib
+, fetchFromGitLab
+, cacert
+, gobject-introspection
+, gtk4
+, glib
+, libadwaita
+, meld
+, python3
+, wrapGAppsHook4
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "turtle";
+  version = "0.6";
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "philippun1";
+    repo = pname;
+    rev = version;
+    hash = "sha256-ShZlGZeIjsMOLrdPsl6WphGZcWPrhTQHv2b7HFVm4do=";
+  };
+  format = "setuptools";
+  nativeBuildInputs = [
+    wrapGAppsHook4
+    gobject-introspection
+  ];
+  buildInputs = [
+    libadwaita
+    gtk4
+    glib
+  ];
+  nativeCheckInputs = [
+    cacert
+  ];
+
+  postInstall = ''
+    install -Dm644 -t $out/share/nautilus-python/extensions $src/plugins/turtle_nautilus.py
+  '';
+
+  # this runs after the wrapPythonScipts function, hence $program_PYTHONPATH is already populated.
+  # the turtle_nautilus.py plugin imports turtlevcs, hence we have to patch it
+  postFixup = ''
+    patchPythonScript "$out/share/nautilus-python/extensions/turtle_nautilus.py"
+  '';
+
+  propagatedBuildInputs =
+    (with python3.pkgs; [
+      pygit2
+      pygobject3
+    ])
+    ++ [
+      meld
+    ];
+
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    # It can't find pygit2 without also adding $PYTHONPATH to the wrapper
+    makeWrapperArgs+=( --prefix PYTHONPATH : $out/${python3.sitePackages}:$PYTHONPATH )
+  '';
+
+  # breaks gobject-introspection
+  strictDeps = false;
+
+  meta = with lib; {
+    description = "A graphical interface for version control intended to run on gnome and nautilus";
+    homepage = "https://gitlab.gnome.org/philippun1/turtle";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ burniintree ];
+    platforms = platforms.linux;
+  };
+}
