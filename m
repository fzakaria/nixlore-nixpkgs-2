From: "ifurther" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyjnius: init at 1.4.0
Date: Fri, 10 Jun 2022 11:51:31 +0000
Message-ID: <177170.patch.dbd69e7feda4@nixpkgs.nixlore.dev>
In-Reply-To: <177170@nixpkgs.nixlore.dev>
References: <177170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177170/commits/dbd69e7feda41f1381ded06caa27ea540a2cf5da
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyjnius/default.nix        | 31 +++++++++++++++++++
 pkgs/development/tools/pipenv/default.nix     |  4 +++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyjnius/default.nix

diff --git a/pkgs/development/python-modules/pyjnius/default.nix b/pkgs/development/python-modules/pyjnius/default.nix
new file mode 100644
index 000000000000..b53dd83205f3
--- /dev/null
+++ b/pkgs/development/python-modules/pyjnius/default.nix
@@ -0,0 +1,31 @@
+{ buildPythonPackage
+, cython
+, fetchPypi
+, jdk
+, lib
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "pyjnius";
+  version = "1.4.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8bc1a1b06fb11df8dd8b8d56f5ecceab614d4ba70cf559c64ae2f146423d53ce";
+  };
+  propagatedBuildInputs = [
+    six
+  ];
+
+  nativeBuildInputs = [ jdk cython ];
+
+  pythonImportsCheck = [ "jnius" ];
+
+  meta = with lib; {
+    description = "A Python module to access Java classes as Python classes using the Java Native Interface (JNI)";
+    homepage = "https://github.com/kivy/pyjnius";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ifurther ];
+  };
+}
diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index 6f51eb892df8..2a8a78f7b52b 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , python3
 , installShellFiles
 }:
@@ -13,6 +14,9 @@ let
     pip
     virtualenv
     virtualenv-clone
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAndroid [
+    pyjnius
   ];
 
   pythonEnv = python3.withPackages runtimeDeps;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5d038c87287..03eb188e0730 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7823,6 +7823,8 @@ in {
 
   pyjks = callPackage ../development/python-modules/pyjks { };
 
+  pyjnius = callPackage ../development/python-modules/pyjnius { };
+
   pyjsparser = callPackage ../development/python-modules/pyjsparser { };
 
   pyjwkest = callPackage ../development/python-modules/pyjwkest { };
