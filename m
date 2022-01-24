From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.ovld: init at 0.3.2
Date: Mon, 24 Jan 2022 20:32:54 +0000
Message-ID: <156598.patch.f2c1d24c5a8b@nixpkgs.nixlore.dev>
In-Reply-To: <156598@nixpkgs.nixlore.dev>
References: <156598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156598/commits/f2c1d24c5a8b7f4f2709184f6763b084915dca2e
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ovld/default.nix           | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/ovld/default.nix

diff --git a/pkgs/development/python-modules/ovld/default.nix b/pkgs/development/python-modules/ovld/default.nix
new file mode 100644
index 000000000000..752478a03cee
--- /dev/null
+++ b/pkgs/development/python-modules/ovld/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, poetry-core
+}:
+
+buildPythonPackage rec {
+  pname = "ovld";
+  version = "0.3.2";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-+JGGNsJAopNRdUBoAZRNQxSCNxCzr71ajbPnnNk5HEI=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "poetry.masonry.api" "poetry.core.masonry.api"
+  '';
+
+  buildInputs = [ poetry-core ];
+
+  pythonImportsCheck = [ "ovld" ];
+
+  meta = with lib; {
+    description = "Advanced multiple dispatch for Python functions";
+    homepage = "https://github.com/breuleux/ovld";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7d06260a4467..b14dcc466a33 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5711,6 +5711,8 @@ in {
 
   ovoenergy = callPackage ../development/python-modules/ovoenergy { };
 
+  ovld = callPackage ../development/python-modules/ovld { };
+
   owslib = callPackage ../development/python-modules/owslib { };
 
   oyaml = callPackage ../development/python-modules/oyaml { };
