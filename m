From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pycardano: init at 0.9.0
Date: Thu, 31 Aug 2023 03:06:06 +0000
Message-ID: <252483.patch.4810bb105ebb@nixpkgs.nixlore.dev>
In-Reply-To: <252483@nixpkgs.nixlore.dev>
References: <252483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252483/commits/4810bb105ebb2295dac27f0c3f1fd9d1a2833176
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycardano/default.nix      | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycardano/default.nix

diff --git a/pkgs/development/python-modules/pycardano/default.nix b/pkgs/development/python-modules/pycardano/default.nix
new file mode 100644
index 0000000000000..8345a3da20655
--- /dev/null
+++ b/pkgs/development/python-modules/pycardano/default.nix
@@ -0,0 +1,67 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+# Python deps
+, blockfrost-python
+, cbor2
+, cose
+, ecpy
+, frozendict
+, frozenlist
+, mnemonic
+, poetry-core
+, pprintpp
+, pynacl
+, setuptools
+, typeguard
+, websocket-client
+}:
+
+let
+  cose_0_9_dev8 = cose.overridePythonAttrs (old: rec {
+    version = "0.9.dev8";
+    src = (old.src.override {
+      rev = "v${version}";
+      hash = "sha256-/jwq2C2nvHInsgPG4jZCr+XsvlUJdYewAkasrUPVaHM=";
+    });
+    pythonImportsCheck = [ "cose" ];
+  });
+
+in buildPythonPackage rec {
+  pname = "pycardano";
+  version = "0.9.0";
+
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "Python-Cardano";
+    repo = "pycardano";
+    rev = "v${version}";
+    hash = "sha256-KRlpGhEzABBh1YWCDcrpW4hyMOhEA1Rla9nh95qdVik=";
+  };
+
+  propagatedBuildInputs = [
+    blockfrost-python
+    cbor2
+    cose_0_9_dev8
+    ecpy
+    frozendict
+    frozenlist
+    mnemonic
+    poetry-core
+    pprintpp
+    pynacl
+    setuptools
+    typeguard
+    websocket-client
+  ];
+
+  pythonImportsCheck = [ "pycardano" ];
+
+  meta = with lib; {
+    description = "A lightweight Cardano library in Python";
+    homepage = "https://github.com/Python-Cardano/pycardano";
+    license = licenses.mit;
+    maintainers = with maintainers; [ t4ccer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0dffd99b77619..38fa2eede5c33 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8818,6 +8818,8 @@ self: super: with self; {
 
   py-cpuinfo = callPackage ../development/python-modules/py-cpuinfo { };
 
+  pycardano = callPackage ../development/python-modules/pycardano { };
+
   pycrc = callPackage ../development/python-modules/pycrc { };
 
   pycritty = callPackage ../development/python-modules/pycritty { };
