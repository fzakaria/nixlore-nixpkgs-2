From: "ccellado" <annplague@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pyvips: init at 2.1.12
Date: Fri, 25 Sep 2020 22:46:26 +0000
Message-ID: <98810.patch.495fdb8b9dca@nixpkgs.nixlore.dev>
In-Reply-To: <98810@nixpkgs.nixlore.dev>
References: <98810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98810/commits/495fdb8b9dca8c909303d5753afbe7c8c45d4650
X-GitHub-Login: ccellado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/pyvips/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyvips/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 72d20a5a702c..5d49fc7b40c3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1280,6 +1280,12 @@
     githubId = 64804;
     name = "Dennis Gosnell";
   };
+  ccellado = {
+    email = "annplague@gmail.com";
+    github = "ccellado";
+    githubId = 44584960;
+    name = "Denis Khalmatov";
+  };
   ceedubs = {
     email = "ceedubs@gmail.com";
     github = "ceedubs";
diff --git a/pkgs/development/python-modules/pyvips/default.nix b/pkgs/development/python-modules/pyvips/default.nix
new file mode 100644
index 000000000000..32d04825e1a2
--- /dev/null
+++ b/pkgs/development/python-modules/pyvips/default.nix
@@ -0,0 +1,38 @@
+{ buildPythonPackage, fetchPypi, python, pytestrunner, gcc, glib, cffi
+, python3Packages, pkgconfig, stdenv, vips, lib}:
+
+buildPythonPackage rec {
+
+  pname = "pyvips";
+
+  version = "2.1.12";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0pg0dxhxgi2m7bb5bi5wpx9hgnbi8ws1bz6w2dldbhi52pizghl4";
+  };
+
+  buildInputs = [
+    python3Packages.pytestrunner
+    python3Packages.pkgconfig
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.cffi
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "pyvips" ];
+  
+  preConfigure = ''
+    export PKG_CONFIG_PATH="${vips.dev}/lib/pkgconfig:${glib.dev}/lib/pkgconfig"
+  '';
+
+  meta = with lib; {
+    description = "A python wrapper for libvips";
+    homepage = "https://github.com/libvips/pyvips";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ccellado ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c356700167eb..b337136e8657 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5025,6 +5025,8 @@ in {
   pystringtemplate = callPackage ../development/python-modules/stringtemplate { };
 
   pyviz-comms = callPackage ../development/python-modules/pyviz-comms { };
+  
+  pyvips = callPackage ../development/python-modules/pyvips { };
 
   pillow = callPackage ../development/python-modules/pillow {
     inherit (pkgs) freetype libjpeg zlib libtiff libwebp tcl lcms2 tk;
