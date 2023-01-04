From: "Jonathan Zielinski" <jozi@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devpi-server: add devpi-web
Date: Wed, 04 Jan 2023 15:42:50 +0000
Message-ID: <209049.patch.539a9a41fa2d@nixpkgs.nixlore.dev>
In-Reply-To: <209049@nixpkgs.nixlore.dev>
References: <209049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209049/commits/539a9a41fa2df7f06cf53ab0b415a21f88bc9478
X-GitHub-Login: 0z13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/devpi-web/default.nix | 55 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/tools/devpi-web/default.nix

diff --git a/pkgs/development/tools/devpi-web/default.nix b/pkgs/development/tools/devpi-web/default.nix
new file mode 100644
index 000000000000..24e1c57db977
--- /dev/null
+++ b/pkgs/development/tools/devpi-web/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildPythonPackage
+, devpi-common
+, fetchPypi
+, glibcLocales
+, pkginfo
+, pluggy
+, py
+, setuptools
+, beautifulsoup4
+, pyramid
+, whoosh
+, devpi-server
+, pyramid_chameleon
+, readme_renderer
+, defusedxml
+}:
+
+buildPythonPackage rec {
+  pname = "devpi-web";
+  version = "4.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-chR7VaOKiyFWar5OYxng1P+/VE+g7/N0kjlUG2a+JaE=";
+  };
+
+  buildInputs = [
+    glibcLocales
+    devpi-server
+  ];
+
+  propagatedBuildInputs = [
+    devpi-common
+    defusedxml
+    pkginfo
+    pluggy
+    beautifulsoup4
+    py
+    whoosh
+    pyramid_chameleon
+    pyramid
+    setuptools
+    readme_renderer
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "http://doc.devpi.net";
+    description = "Addon for devpi-server, a searchable web-interface";
+    license = licenses.mit;
+    maintainers = [ "jozi" ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d26ccb74c05..58b6acd41f08 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13988,6 +13988,8 @@ with pkgs;
 
   devpi-server = python3Packages.callPackage ../development/tools/devpi-server {};
 
+  devpi-web = python3Packages.callPackage ../development/tools/devpi-web {};
+
   dictu = callPackage ../development/compilers/dictu { };
 
   ecl = callPackage ../development/compilers/ecl { };
