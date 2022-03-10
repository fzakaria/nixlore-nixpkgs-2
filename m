From: "Mr Hedgehog" <hedgehog@mrhedgehog.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gasp: init at 0.6.1
Date: Thu, 10 Mar 2022 23:39:05 +0000
Message-ID: <163633.patch.6ae894915c04@nixpkgs.nixlore.dev>
In-Reply-To: <163633@nixpkgs.nixlore.dev>
References: <163633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163633/commits/6ae894915c045d153cadf8094391bd998531576d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gasp/default.nix           | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/gasp/default.nix

diff --git a/pkgs/development/python-modules/gasp/default.nix b/pkgs/development/python-modules/gasp/default.nix
new file mode 100644
index 000000000000..920baaed4e36
--- /dev/null
+++ b/pkgs/development/python-modules/gasp/default.nix
@@ -0,0 +1,33 @@
+{ lib, buildPythonPackage, fetchPypi, pythonOlder,
+fetchgit, tkinter, pygame, python3, xvfb-run }:
+
+buildPythonPackage rec {
+  pname = "gasp";
+  version = "0.6.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-3h90H+E0pvDtpT/eQUsLjnnFholbxxk7K66exB6W3vo=";
+  };
+
+  propagatedBuildInputs = [ tkinter pygame ];
+  checkInputs = [ xvfb-run tkinter pygame ];
+
+  dontUsePythonRemoveTestsDir = true;
+
+  checkPhase = ''
+    xvfb-run -s '-screen 0 800x600x24' ${python3.interpreter} tests/test_graphics.py
+  '';
+
+  pythonImportsCheck = [ "gasp" ];
+
+  meta = with lib; {
+    homepage = "https://codeberg.org/GASP/GASP_Code";
+    description = "Module which helps to write 1980's style arcade games.";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ thehedgeh0g ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e553cf8addf..abf703733239 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3363,6 +3363,8 @@ in {
 
   garminconnect = callPackage ../development/python-modules/garminconnect { };
 
+  gasp = callPackage ../development/python-modules/gasp { };
+
   gast = callPackage ../development/python-modules/gast { };
 
   garages-amsterdam = callPackage ../development/python-modules/garages-amsterdam { };
