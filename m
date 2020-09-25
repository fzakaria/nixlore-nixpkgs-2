From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hotdoc: init at 0.12.2
Date: Fri, 25 Sep 2020 15:44:00 +0000
Message-ID: <98767.patch.fb2fc9552aac@nixpkgs.nixlore.dev>
In-Reply-To: <98767@nixpkgs.nixlore.dev>
References: <98767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98767/commits/fb2fc9552aac7c11b2198a56d83c2cc07082fbf4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/hotdoc/default.nix | 70 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/tools/hotdoc/default.nix

diff --git a/pkgs/development/tools/hotdoc/default.nix b/pkgs/development/tools/hotdoc/default.nix
new file mode 100644
index 000000000000..5796b1efa15d
--- /dev/null
+++ b/pkgs/development/tools/hotdoc/default.nix
@@ -0,0 +1,70 @@
+{ lib
+, python3Packages
+, pkg-config
+, flex
+, cmake
+, glib
+, json-glib
+, libxml2
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "hotdoc";
+  version = "0.12.2";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "0nypvcqp4b0qfps35f7mz3d90zjh0v5wawpd06ra28q92nxblx17";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    flex
+    cmake
+  ];
+
+  # Cmake is needed to build a c extension CMARK, but the build system is still
+  # python
+  dontUseCmakeConfigure = true;
+
+  propagatedBuildInputs = with python3Packages; [
+    pyyaml
+    lxml
+    schema
+    appdirs
+    wheezy-template
+    toposort
+    xdg
+    dbus-deviation
+    setuptools
+    pkgconfig
+    networkx
+    cchardet
+  ];
+
+  buildInputs = [
+    glib
+    json-glib
+    libxml2
+  ];
+
+  prePatch =
+    # https://github.com/hotdoc/hotdoc/issues/210
+  ''
+    substituteInPlace setup.py \
+      --replace wheezy.template==0.1.167 wheezy.template \
+      --replace networkx==1.11 networkx \
+      --replace pkgconfig==1.1.0 pkgconfig
+  '';
+
+  # https://hotdoc.github.io/installing.html#build-options
+  HOTDOC_BUILD_C_EXTENSION = "enabled";
+
+  meta = {
+    description = "The tastiest API documentation system";
+    homepage = "https://hotdoc.github.io/";
+    license = with lib.licenses; [ lgpl21Plus ];
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b1d6353b04f..6c83f4754e8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4443,6 +4443,8 @@ in
 
   host = bind.host;
 
+  hotdoc = callPackage ../development/tools/hotdoc { };
+
   hotpatch = callPackage ../development/libraries/hotpatch { };
 
   hotspot = libsForQt5.callPackage ../development/tools/analysis/hotspot { };
