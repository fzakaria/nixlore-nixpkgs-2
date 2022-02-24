From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] python3Packages.precise-runner: init at 0.3.1
Date: Thu, 24 Feb 2022 00:29:33 +0000
Message-ID: <161596.patch.dee64ca3c55d@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/dee64ca3c55d3279384ce4afb5ad2fc08db409f0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/precise-runner/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/precise-runner/default.nix

diff --git a/pkgs/development/python-modules/precise-runner/default.nix b/pkgs/development/python-modules/precise-runner/default.nix
new file mode 100644
index 000000000000..e74d31b9d9b0
--- /dev/null
+++ b/pkgs/development/python-modules/precise-runner/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pyaudio
+, pytestCheckHook
+}:
+
+let
+  pname = "precise-runner";
+  version = "0.3.1";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-GkZCCftL8KP11aQoMQyypwSHoBprw6lg0d2pCviWuA0=";
+  };
+
+  propagatedBuildInputs = [
+    pyaudio
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "precise_runner"
+  ];
+
+  meta = with lib; {
+    description = "";
+    homepage = "";
+    license = licenses.asl20;
+    maintainers = teams.mycroft.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b70c5a020c6..5f5826b8cfa4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6567,6 +6567,8 @@ in {
 
   precis-i18n = callPackage ../development/python-modules/precis-i18n { };
 
+  precise-runner = callPackage ../development/python-modules/precise-runner { };
+
   prefixed = callPackage ../development/python-modules/prefixed { };
 
   pre-commit-hooks = callPackage ../development/python-modules/pre-commit-hooks { };
