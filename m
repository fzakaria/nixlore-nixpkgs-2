From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] python3Packages.mycroft-messagebus-client: init at 0.9.6
Date: Thu, 24 Feb 2022 00:29:29 +0000
Message-ID: <161596.patch.ed5c399fb83e@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/ed5c399fb83e00ad2d6c8ac669f129efec533c8a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mycroft-messagebus-client/default.nix     | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/mycroft-messagebus-client/default.nix

diff --git a/pkgs/development/python-modules/mycroft-messagebus-client/default.nix b/pkgs/development/python-modules/mycroft-messagebus-client/default.nix
new file mode 100644
index 000000000000..fc2bcf296463
--- /dev/null
+++ b/pkgs/development/python-modules/mycroft-messagebus-client/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+
+# runtime
+, pyee
+, websocket-client
+
+# tests
+, pytestCheckHook
+}:
+
+let
+  pname = "mycroft-messagebus-client";
+  version = "0.9.6";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-u7jpSzuNvO5faAuUv4MOAM37oPVLmLu5ODoKLlZoZUY=";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace "pyee==8.1.0" "pyee>=8.1.0"
+  '';
+
+  propagatedBuildInputs = [
+    pyee
+    websocket-client
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "mycroft_bus_client"
+  ];
+
+  meta = with lib; {
+    description = "Python module for connecting to the mycroft messagebus";
+    homepage = "https://github.com/MycroftAI/mycroft-messagebus-client";
+    license = licenses.asl20;
+    maintainers = teams.mycroft.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b326d1ba78e5..cd8cb92c4993 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5416,6 +5416,8 @@ in {
 
   mxnet = callPackage ../development/python-modules/mxnet { };
 
+  mycroft-messagebus-client = callPackage ../development/python-modules/mycroft-messagebus-client { };
+
   myfitnesspal = callPackage ../development/python-modules/myfitnesspal { };
 
   mygpoclient = callPackage ../development/python-modules/mygpoclient { };
