From: "leo60228" <leo@60228.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qtsass: init at 0.4.0
Date: Mon, 05 Dec 2022 16:52:39 +0000
Message-ID: <204656.patch.0624ea1fb864@nixpkgs.nixlore.dev>
In-Reply-To: <204656@nixpkgs.nixlore.dev>
References: <204656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204656/commits/0624ea1fb86466f1ec92e5b2f89646338bb98f06
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qtsass/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/qtsass/default.nix

diff --git a/pkgs/development/python-modules/qtsass/default.nix b/pkgs/development/python-modules/qtsass/default.nix
new file mode 100644
index 000000000000..5e85429a9628
--- /dev/null
+++ b/pkgs/development/python-modules/qtsass/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, flaky
+, libsass
+, pytestCheckHook
+, pythonRelaxDepsHook
+}:
+
+buildPythonPackage rec {
+  pname = "qtsass";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "spyder-ide";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "LzLTI22rE/mrzAjBHMDgWfa2Cdm/KP76D8QJvxyMbeo=";
+  };
+
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
+
+  propagatedBuildInputs = [ libsass ];
+
+  checkInputs = [ pytestCheckHook flaky ];
+
+  pythonRelaxDeps = [ "libsass" ];
+
+  pytestFlagsArray = [ "tests/" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/spyder-ide/qtsass";
+    description = "Compile SASS files to Qt stylesheets";
+    license = licenses.mit;
+    maintainers = with maintainers; [ leo60228 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ca99c980872..e9df105c5763 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11927,6 +11927,8 @@ with pkgs;
 
   qtikz = libsForQt5.callPackage ../applications/graphics/ktikz { };
 
+  qtsass = with python3.pkgs; toPythonApplication qtsass;
+
   qtspim = libsForQt5.callPackage ../development/tools/misc/qtspim { };
 
   quadrafuzz = callPackage ../applications/audio/quadrafuzz { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad48d07ba5d8..23fbb2871472 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10458,6 +10458,8 @@ self: super: with self; {
 
   qtpy = callPackage ../development/python-modules/qtpy { };
 
+  qtsass = callPackage ../development/python-modules/qtsass { };
+
   quadprog = callPackage ../development/python-modules/quadprog { };
 
   qualysclient = callPackage ../development/python-modules/qualysclient { };
