From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] python3Packages.pako: init at 0.3.1
Date: Thu, 24 Feb 2022 00:29:26 +0000
Message-ID: <161596.patch.48f799c98b93@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/48f799c98b934a1b131f11cc44871b797c5effaa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pako/default.nix           | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/pako/default.nix

diff --git a/pkgs/development/python-modules/pako/default.nix b/pkgs/development/python-modules/pako/default.nix
new file mode 100644
index 000000000000..c5ede1d6e8c0
--- /dev/null
+++ b/pkgs/development/python-modules/pako/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, appdirs
+}:
+
+let
+  pname = "pako";
+  version = "0.3.1";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-wDOgc7uBjKM2rh/MuiZVvWDf53dE+F1FF6vTFg1yIx8=";
+  };
+
+  propagatedBuildInputs = [
+    appdirs
+  ];
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "pako"
+  ];
+
+  meta = with lib; {
+    description = "The universal package manager library";
+    homepage = "https://github.com/MycroftAI/pako";
+    license = licenses.asl20;
+    maintainers = teams.mycroft.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a65731c951e9..ee8c8628db95 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5967,6 +5967,8 @@ in {
 
   paho-mqtt = callPackage ../development/python-modules/paho-mqtt { };
 
+  pako = callPackage ../development/python-modules/pako { };
+
   palace = callPackage ../development/python-modules/palace { };
 
   palettable = callPackage ../development/python-modules/palettable { };
