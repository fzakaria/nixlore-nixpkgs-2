From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meshroom: init
Date: Wed, 15 Feb 2023 00:18:20 +0000
Message-ID: <216403.patch.897f0a404c5f@nixpkgs.nixlore.dev>
In-Reply-To: <216403@nixpkgs.nixlore.dev>
References: <216403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216403/commits/897f0a404c5f9a577808c29d44f1bdae8b77620f
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/meshroom/default.nix             | 123 ++++++++++++++++++
 .../graphics/meshroom/qmlalembic.nix          |  46 +++++++
 .../graphics/meshroom/qtalicevision.nix       |  51 ++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 222 insertions(+)
 create mode 100644 pkgs/applications/graphics/meshroom/default.nix
 create mode 100644 pkgs/applications/graphics/meshroom/qmlalembic.nix
 create mode 100644 pkgs/applications/graphics/meshroom/qtalicevision.nix

diff --git a/pkgs/applications/graphics/meshroom/default.nix b/pkgs/applications/graphics/meshroom/default.nix
new file mode 100644
index 000000000000..0ec10c516b05
--- /dev/null
+++ b/pkgs/applications/graphics/meshroom/default.nix
@@ -0,0 +1,123 @@
+{ lib
+, fetchFromGitHub
+, callPackage
+, alice-vision
+, python3
+, qtbase
+, qtdeclarative
+, qttools
+, qtquickcontrols
+, qtquickcontrols2
+, qtgraphicaleffects
+, qt3d
+, qtlocation
+, qtcharts
+, wrapQtAppsHook
+, makeWrapper
+}:
+
+let
+  validLocalVersion = s: builtins.match "^[a-zA-Z0-9.]+$" s != null;
+  mkLocalVersion = s: let s' = lib.replaceStrings ["-"] ["."] s; in lib.throwIfNot (validLocalVersion s') "invalid local version ${s'}" s';
+  qtalicevision = callPackage ./qtalicevision.nix { };
+  qmlalembic = callPackage ./qmlalembic.nix { };
+
+in
+python3.pkgs.buildPythonApplication rec {
+  pname = "meshroom";
+  version = "unstable-2023-02-09";
+
+  src = fetchFromGitHub {
+    owner = "alicevision";
+    repo = pname;
+    rev = "334bfc8b00b6f82e8405a3c7537c8936abace124";
+    hash = "sha256-RjayS1SfG17T5Xn5P6JBg5nNGZVSLuZ7X5aAWrlHVPg=";
+  };
+
+  format = "pyproject";
+
+  ppl = ''
+    [tool.poetry]
+    name = "${pname}"
+    version = "2021.1.0+${mkLocalVersion version}"
+    description = "Meshroom"
+    authors = ["nobody"]
+    readme = "README.md"
+    packages = [{include = "meshroom"}]
+
+    [tool.poetry.dependencies]
+    python = "^3.7"
+    psutil = "^5.9"
+    PySide2 = "^5.11"
+
+    [tool.poetry.scripts]
+    meshroom = 'meshroom.ui.__main__:main'
+
+    [build-system]
+    requires = ["poetry-core"]
+    build-backend = "poetry.core.masonry.api"
+  '';
+  #  markdown = "^2.4"
+
+
+  passAsFile = [ "ppl" ];
+
+  postPatch = ''
+    rm setup.py
+    cp $pplPath pyproject.toml
+
+    sed -i 's/^/  /' meshroom/ui/__main__.py
+    sed -i '1 i\def main():''\n' meshroom/ui/__main__.py
+  '';
+
+  makeWrapperArgs = [
+    "--set ALICEVISION_ROOT ${alice-vision.dev}"
+    "--set MESHROOM_OUTPUT_QML_WARNINGS 1"
+    "\${qtWrapperArgs[@]}"
+  ];
+
+  nativeBuildInputs = [
+    python3.pkgs.poetry-core
+
+    makeWrapper
+
+    wrapQtAppsHook
+
+    qtbase
+    qttools
+    qtdeclarative
+    qtquickcontrols
+    qtquickcontrols2
+    qtgraphicaleffects
+    qt3d
+    qtlocation
+    qtcharts
+
+    qmlalembic
+    qtalicevision
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    # cx_Freeze
+    pyside2
+    psutil
+    requests
+    markdown2
+    qtpy
+    pysideShiboken
+  ];
+
+  nativeCheckInputs = [
+    python3.pkgs.pytestCheckHook
+  ];
+
+  meta = {
+    description = "3D Reconstruction Software";
+    homepage = "https://github.com/alicevision/meshroom";
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ tmarkus ];
+  };
+}
+
+
diff --git a/pkgs/applications/graphics/meshroom/qmlalembic.nix b/pkgs/applications/graphics/meshroom/qmlalembic.nix
new file mode 100644
index 000000000000..0bda7a0316dd
--- /dev/null
+++ b/pkgs/applications/graphics/meshroom/qmlalembic.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, cmake
+, fetchFromGitHub
+, alembic
+, qtbase
+, qtdeclarative
+, qt3d
+, wrapQtAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qmlalembic";
+  version = "unstable-2023-02-08";
+
+  src = fetchFromGitHub {
+    owner = "alicevision";
+    repo = pname;
+    rev = "e9ca28118d649ad4e937a85b1c9d33acc178f533";
+    hash = "sha256-5FoQTEEOrfljigo69ucX9Sugu3psbJ6A7aSGsFCmsr4=";
+  };
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/${qtbase.qtQmlPrefix}/.."
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    alembic.dev
+    qtbase
+    qtdeclarative
+    qt3d
+  ];
+
+  meta = {
+    description = "3D Reconstruction Software";
+    homepage = "https://github.com/alicevision/meshroom";
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ tmarkus ];
+  };
+}
diff --git a/pkgs/applications/graphics/meshroom/qtalicevision.nix b/pkgs/applications/graphics/meshroom/qtalicevision.nix
new file mode 100644
index 000000000000..9acf65c7464f
--- /dev/null
+++ b/pkgs/applications/graphics/meshroom/qtalicevision.nix
@@ -0,0 +1,51 @@
+{ lib
+, stdenv
+, cmake
+, fetchFromGitHub
+, alice-vision
+, qtbase
+, qtdeclarative
+, qt3d
+, qtcharts
+, qttools
+, wrapQtAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qtalicevision";
+  version = "unstable-2023-01-18";
+
+  src = fetchFromGitHub {
+    owner = "alicevision";
+    repo = pname;
+    rev = "cba5efc6fc933206c147a10f079c427534bf2599";
+    hash = "sha256-2nZctjGxTHK9mq8yOgqCpPwe/+KS7e7sML4F++a89GI=";
+  };
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/${qtbase.qtQmlPrefix}/.."
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    wrapQtAppsHook
+    qttools
+  ];
+
+  buildInputs = [
+    alice-vision
+    qtbase
+    qtdeclarative
+    qt3d
+    qtcharts
+    # tbb_2021_8
+  ];
+
+  meta = {
+    description = "3D Reconstruction Software";
+    homepage = "https://github.com/alicevision/meshroom";
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ tmarkus ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4fea398d00ad..2c84f50f9fff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39770,4 +39770,6 @@ with pkgs;
   zf = callPackage ../tools/misc/zf { };
 
   isolate = callPackage ../tools/security/isolate { };
+
+  meshroom = libsForQt5.callPackage ../applications/graphics/meshroom { };
 }
