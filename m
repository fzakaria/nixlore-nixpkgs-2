From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.pygobject-stubs: init at 2.3.1
Date: Sat, 25 Feb 2023 08:51:11 +0000
Message-ID: <218186.patch.5fb18217fa9a@nixpkgs.nixlore.dev>
In-Reply-To: <218186@nixpkgs.nixlore.dev>
References: <218186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218186/commits/5fb18217fa9a5406a8bebca8a50f906dbe672845
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pygobject-stubs/default.nix               | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/pygobject-stubs/default.nix

diff --git a/pkgs/development/python-modules/pygobject-stubs/default.nix b/pkgs/development/python-modules/pygobject-stubs/default.nix
new file mode 100644
index 000000000000..788ca6c13786
--- /dev/null
+++ b/pkgs/development/python-modules/pygobject-stubs/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, useGtk3 ? false
+, useLibsoup2 ? false
+}:
+
+let
+  config = lib.optionals useGtk3 [
+    "Gtk3"
+    "Gdk3"
+    "GtkSource4"
+  ] ++ lib.optionals useLibsoup2 [
+    "Soup2"
+  ];
+in
+buildPythonPackage rec {
+  pname = "pygobject-stubs";
+  version = "2.3.1";
+
+  format = "pyproject";
+
+  src = fetchPypi {
+    pname = "PyGObject-stubs";
+    inherit version;
+    hash = "sha256-GgXQD6/mGtMh42u6ohgEEEsidsvPuRI1TJz+BPDC6u4=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  env = lib.optionalAttrs (config != []) {
+    # Choose which version of libraries to use since only one version can be exported under the name.
+    PYGOBJECT_STUB_CONFIG = lib.concatStringsSep "," config;
+  };
+
+  # Nothing to check.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Typing stubs for PyGObject";
+    homepage = "https://github.com/pygobject/pygobject-stubs";
+    license = licenses.lgpl21Plus;
+    maintainers = teams.gnome.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89e91b3b95c0..3aada62ec712 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8153,6 +8153,8 @@ self: super: with self; {
     inherit (pkgs.buildPackages) meson;
   };
 
+  pygobject-stubs = callPackage ../development/python-modules/pygobject-stubs { };
+
   pygogo = callPackage ../development/python-modules/pygogo { };
 
   pygpgme = callPackage ../development/python-modules/pygpgme { };
