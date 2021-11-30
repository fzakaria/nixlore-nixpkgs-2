From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.terraformpy: init at 1.3.1
Date: Tue, 30 Nov 2021 22:53:45 +0000
Message-ID: <148084.patch.53300d164357@nixpkgs.nixlore.dev>
In-Reply-To: <148084@nixpkgs.nixlore.dev>
References: <148084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148084/commits/53300d1643572b207ca4aece8ceacfe1c3f0ddfd
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/terraformpy/default.nix    | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/terraformpy/default.nix

diff --git a/pkgs/development/python-modules/terraformpy/default.nix b/pkgs/development/python-modules/terraformpy/default.nix
new file mode 100644
index 000000000000..1a11ac75893a
--- /dev/null
+++ b/pkgs/development/python-modules/terraformpy/default.nix
@@ -0,0 +1,43 @@
+{ lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  schematics,
+  six,
+  pytest,
+  pytest-mock,
+  pytest-cov,
+}:
+
+buildPythonPackage rec {
+  pname = "terraformpy";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "NerdWalletOSS";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-cm7t2H7g01cptNspgTr3NI8Fk1ryWEUwdGnLZC1cN6A=";
+  };
+
+  propagatedBuildInputs = [
+    six
+    schematics
+  ];
+
+  checkInputs = [
+    pytest
+    pytest-cov
+    pytest-mock
+  ];
+
+  checkPhase = ''
+    pytest
+  '';
+
+  meta = with lib; {
+    description = "Terraformpy is a library and command line tool to supercharge your Terraform configs using a full fledged Python environment";
+    homepage = "https://github.com/NerdWalletOSS/terraformpy";
+    license = licenses.asl20;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7fbfaf900c21..d1f4818f6649 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9365,6 +9365,8 @@ in {
 
   tern = callPackage ../development/python-modules/tern { };
 
+  terraformpy = callPackage ../development/python-modules/terraformpy { };
+
   tesla-wall-connector = callPackage ../development/python-modules/tesla-wall-connector { };
 
   teslajsonpy = callPackage ../development/python-modules/teslajsonpy { };
