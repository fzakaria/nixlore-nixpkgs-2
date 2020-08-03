From: "Roger Qiu" <roger@formbay.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.altair-transform: init at 0.2.0
Date: Mon, 03 Aug 2020 06:55:45 +0000
Message-ID: <94591.patch.8ffed140ebac@nixpkgs.nixlore.dev>
In-Reply-To: <94591@nixpkgs.nixlore.dev>
References: <94591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94591/commits/8ffed140ebac39b45dc728d02a29546c9b1dc06e
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../altair-transform/default.nix              | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/altair-transform/default.nix

diff --git a/pkgs/development/python-modules/altair-transform/default.nix b/pkgs/development/python-modules/altair-transform/default.nix
new file mode 100644
index 000000000000..2eee64e8c4a5
--- /dev/null
+++ b/pkgs/development/python-modules/altair-transform/default.nix
@@ -0,0 +1,45 @@
+{ buildPythonPackage
+, fetchPypi
+, ply
+, altair
+, numpy
+, pandas
+, dataclasses
+, pytest
+, jinja2
+, lib
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "altair_transform";
+  version = "0.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0rid432fqslaaqjnpd4fm5hxq88160w5yqr6qsm4n9bi795cjj5k";
+  };
+
+  propagatedBuildInputs = [
+    ply
+    altair
+    numpy
+    pandas
+  ] ++ lib.optionals (pythonOlder "3.7") [ dataclasses ];
+
+  checkInputs = [
+    jinja2
+    pytest
+  ];
+
+  checkPhase = ''
+    pytest
+  '';
+
+  meta = {
+    homepage = "https://github.com/altair-viz/altair-transform";
+    description = "Python evaluation of Altair/Vega-Lite transforms";
+    license = lib.licenses.mit;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4cc74d37bbcc..2004dc442fcc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1771,6 +1771,8 @@ in {
 
   altair = callPackage ../development/python-modules/altair { };
 
+  altair-transform = callPackage ../development/python-modules/altair-transform { };
+
   vega = callPackage ../development/python-modules/vega { };
 
   accupy = callPackage ../development/python-modules/accupy { };
