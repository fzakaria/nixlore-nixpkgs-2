From: "Claudio Maggioni (maggicl)" <maggicl@kolabnow.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sphinx-autodoc-typehints: init at 1.12.0
Date: Mon, 02 Aug 2021 11:15:37 +0000
Message-ID: <132407.patch.058e98427569@nixpkgs.nixlore.dev>
In-Reply-To: <132407@nixpkgs.nixlore.dev>
References: <132407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132407/commits/058e98427569bbfce6cb69bfa7af51dda0c4a1de
X-GitHub-Login: maggicl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-autodoc-typehints/default.nix      | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix

diff --git a/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix b/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
new file mode 100644
index 000000000000..13022d9dec1e
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools-scm
+, setuptools
+, sphinx
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-autodoc-typehints";
+  version = "1.12.0";
+
+  nativeBuildInputs = [ setuptools-scm ];
+  buildInputs = [ setuptools ];
+  propagatedBuildInputs = [ sphinx ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0llzia8clzq7vvpwf0ifr1cxjk73fjg3d79rn60p5170vgcifdhr";
+  };
+
+  meta = with lib; {
+    description =
+    ''
+      Extension that allows you to use Python 3 annotations for documenting
+      acceptable argument types and return value types of functions
+    '';
+    homepage = "https://github.com/agronholm/sphinx-autodoc-typehints";
+    license = with licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5a4a04c163dd..c0262402ece9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8329,6 +8329,8 @@ in {
 
   sphinx-argparse = callPackage ../development/python-modules/sphinx-argparse { };
 
+  sphinx-autodoc-typehints = callPackage ../development/python-modules/sphinx-autodoc-typehints { };
+
   sphinx-autobuild = callPackage ../development/python-modules/sphinx-autobuild { };
 
   sphinx-copybutton = callPackage ../development/python-modules/sphinx-copybutton { };
