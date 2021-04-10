From: "Holger Peters" <holger.peters@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add pyramid_tm
Date: Sat, 10 Apr 2021 10:42:28 +0000
Message-ID: <119007.patch.500740d1b159@nixpkgs.nixlore.dev>
In-Reply-To: <119007@nixpkgs.nixlore.dev>
References: <119007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119007/commits/500740d1b15998d3c5e7cdb6657ea88f3c84b732
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyramid_tm/default.nix     | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyramid_tm/default.nix

diff --git a/pkgs/development/python-modules/pyramid_tm/default.nix b/pkgs/development/python-modules/pyramid_tm/default.nix
new file mode 100644
index 000000000000..d7cf49b18196
--- /dev/null
+++ b/pkgs/development/python-modules/pyramid_tm/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, transaction
+, pyramid
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "pyramid_chameleon";
+  version = "2.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "d176792a50eb015d7865b44bd9b24a7bd0489fa9a5cebbd17b9e05048cef9014";
+  };
+
+  propagatedBuildInputs = [ pyramid transaction setuptools ];
+
+  pythonImportsCheck = [ "pyramid_tm" ];
+
+  meta = with lib; {
+    description = "Transaction manager for pyramid";
+    homepage = "https://github.com/Pylons/pyramid_tm";
+    license = licenses.bsd0;
+    maintainers = with maintainers; [ holgerpeters ];
+  };
+}
