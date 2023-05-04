From: "Hadrien Caron" <hadrien.caron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gaupol: init at 1.11.0
Date: Thu, 04 May 2023 04:07:46 +0000
Message-ID: <229802.patch.ffb6b6078e80@nixpkgs.nixlore.dev>
In-Reply-To: <229802@nixpkgs.nixlore.dev>
References: <229802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229802/commits/ffb6b6078e80d7dc0a35e1e95dff71070971d94a
X-GitHub-Login: hadriencaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/gaupol/default.nix | 73 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/applications/video/gaupol/default.nix

diff --git a/pkgs/applications/video/gaupol/default.nix b/pkgs/applications/video/gaupol/default.nix
new file mode 100644
index 000000000000..c6be1367285c
--- /dev/null
+++ b/pkgs/applications/video/gaupol/default.nix
@@ -0,0 +1,73 @@
+{ lib
+, python39
+, fetchFromGitHub
+, gnome
+, gobject-introspection
+, gtk3
+, bash
+, cairo
+, glibcLocales
+, wrapGAppsHook
+}:
+
+let
+  python = python39;
+in python.pkgs.buildPythonApplication rec {
+  pname = "gaupol";
+  version = "1.11.0";
+
+  src = fetchFromGitHub {
+    owner = "otsaloma";
+    repo = "gaupol";
+    rev = version;
+    hash = "sha256-iF2ScQFYxYM2o18Cfy6U6JAZxIiZSsGrWEb4yjyECwc=";
+  };
+
+  propagatedBuildInputs = with python.pkgs; [
+    cairo
+    gobject-introspection
+    gtk3
+    pygobject3
+  ];
+
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    gtk3
+    gnome.adwaita-icon-theme
+  ];
+
+  checkInputs = [
+    glibcLocales
+  ];
+
+  nativeCheckInputs = with python.pkgs; [
+    flake8
+  ];
+
+
+  checkPhase = ''
+    make check
+  '';
+
+
+  postInstall = ''
+    # Causes fatal ldconfig cache generation attempt on non-NixOS Linux
+    for mkfile in $out/lib/python3.9/site-packages/aeidon/paths.py ; do
+      substituteInPlace $mkfile \
+        --replace '/gaupol-1.11.data/data/share' $out/share
+    done
+  '';
+
+
+  meta = with lib; {
+    homepage = "https://github.com/otsaloma/gaupol";
+    description = "Editor for text-based subtitle files";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9bd1e400042d..0f6fb5696921 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23945,6 +23945,8 @@ with pkgs;
 
   subdl = callPackage ../applications/video/subdl { };
 
+  gaupol = callPackage ../applications/video/gaupol { };
+
   subtitleedit = callPackage ../applications/video/subtitleedit { };
 
   subtitleeditor = callPackage ../applications/video/subtitleeditor { };
