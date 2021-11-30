From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.schemtics: init at 2.1.1
Date: Tue, 30 Nov 2021 22:53:44 +0000
Message-ID: <148084.patch.25d6ed18233e@nixpkgs.nixlore.dev>
In-Reply-To: <148084@nixpkgs.nixlore.dev>
References: <148084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148084/commits/25d6ed18233ec25585ad5e4126eab01c3dd0c933
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/schematics/default.nix     | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/schematics/default.nix

diff --git a/pkgs/development/python-modules/schematics/default.nix b/pkgs/development/python-modules/schematics/default.nix
new file mode 100644
index 000000000000..2ca8511a96ea
--- /dev/null
+++ b/pkgs/development/python-modules/schematics/default.nix
@@ -0,0 +1,47 @@
+{ lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pytest-runner,
+  pytestCheckHook,
+  python-dateutil,
+  pymongo,
+  mock,
+  coverage
+}:
+
+buildPythonPackage rec {
+  pname = "schematics";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-jclKcX/4QbRCuWKdKq97Wo3q10Rbkt7/R8AJQTwnwVk=";
+  };
+
+  nativeBuildInputs = [
+    pytest-runner
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    python-dateutil
+    pymongo
+    mock
+    coverage
+  ];
+
+  # mo_installer is not maintained and not required for running this
+  # package
+  postPatch = ''
+    substituteInPlace setup.py --replace "'mo_installer'," ""
+  '';
+
+  meta = with lib; {
+    description = "Python Data Structures for Humans";
+    homepage = "https://github.com/schematics/schematics";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40e0c5b44ff8..7fbfaf900c21 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8534,6 +8534,8 @@ in {
 
   schema-salad = callPackage ../development/python-modules/schema-salad { };
 
+  schematics = callPackage ../development/python-modules/schematics { };
+
   schiene = callPackage ../development/python-modules/schiene { };
 
   scikit-bio = callPackage ../development/python-modules/scikit-bio { };
