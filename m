From: "Ivan Tkachev" <ivan.tkachev@annalect.omd.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.marshmallow-oneofschema: init at 2.1.0
Date: Tue, 29 Jun 2021 14:22:32 +0000
Message-ID: <128632.patch.e6a4acc6ad48@nixpkgs.nixlore.dev>
In-Reply-To: <128632@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632/commits/e6a4acc6ad4860be7211176bea9054bf02e8de0c
X-GitHub-Login: ivan-tkatchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../marshmallow-oneofschema/default.nix       | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/marshmallow-oneofschema/default.nix

diff --git a/pkgs/development/python-modules/marshmallow-oneofschema/default.nix b/pkgs/development/python-modules/marshmallow-oneofschema/default.nix
new file mode 100644
index 000000000000..343c5952a434
--- /dev/null
+++ b/pkgs/development/python-modules/marshmallow-oneofschema/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildPythonPackage, fetchPypi, marshmallow, setuptools }:
+
+buildPythonPackage rec {
+  pname = "marshmallow-oneofschema";
+  version = "2.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0s0yr7nv06sfgxglghl2vq74g3m49j60k1hi2qzfsv4bj8hvs35k";
+  };
+
+  propagatedBuildInputs = [ marshmallow setuptools ];
+
+  pythonImportsCheck = [ "marshmallow_oneofschema" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/marshmallow-code/marshmallow-oneofschema";
+    description = "Marshmallow library extension that allows schema (de)multiplexing";
+    license = licenses.mit;
+    maintainers = [ maintainers.ivan-tkatchev ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a611194da821..2e61983ead98 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4321,6 +4321,8 @@ in {
 
   marshmallow-enum = callPackage ../development/python-modules/marshmallow-enum { };
 
+  marshmallow-oneofschema = callPackage ../development/python-modules/marshmallow-oneofschema { };
+
   marshmallow-polyfield = callPackage ../development/python-modules/marshmallow-polyfield { };
 
   marshmallow-sqlalchemy = callPackage ../development/python-modules/marshmallow-sqlalchemy { };
