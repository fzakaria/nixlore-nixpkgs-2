From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] added htmltools
Date: Wed, 10 May 2023 02:34:55 +0000
Message-ID: <230987.patch.735ea827cfbe@nixpkgs.nixlore.dev>
In-Reply-To: <230987@nixpkgs.nixlore.dev>
References: <230987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230987/commits/735ea827cfbe676a728b84d8d67101e2ac36aca4
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/htmltools/default.nix      | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/htmltools/default.nix

diff --git a/pkgs/development/python-modules/htmltools/default.nix b/pkgs/development/python-modules/htmltools/default.nix
new file mode 100644
index 000000000000..8b85a2b1d926
--- /dev/null
+++ b/pkgs/development/python-modules/htmltools/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, python
+, pythonOlder
+, typing-extensions
+, packaging
+, setuptools
+# Test inputs
+, pytest
+, snapshottest
+}:
+
+buildPythonPackage rec {
+  pname = "htmltools";
+  version = "0.2.1";
+  format = "setuptools";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "rstudio";
+    repo = "py-htmltools";
+    rev = "v${version}";
+    hash = "sha256-QH8DPQBmhCOsUY6AE7K/6o9N8rvh45SbwauTSEdzcWk=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    typing-extensions
+    packaging
+  ];
+
+  nativeCheckInputs = [
+    pytest
+    snapshottest
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    pytest tests/
+    runHook postCheck
+  '';
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "htmltools" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/rstudio/py-htmltools";
+    changelog = "https://github.com/rstudio/py-htmltools/blob/main/CHANGELOG.md";
+    description = "Tools for creating, manipulating, and writing HTML from Python.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nviets ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ff799a3bc250..7b3b2bca633c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4569,6 +4569,8 @@ self: super: with self; {
 
   htmlmin = callPackage ../development/python-modules/htmlmin { };
 
+  htmltools = callPackage ../development/python-modules/htmltools { };
+
   html-sanitizer = callPackage ../development/python-modules/html-sanitizer { };
 
   html-text = callPackage ../development/python-modules/html-text { };
@@ -10552,6 +10554,8 @@ self: super: with self; {
 
   rsa = callPackage ../development/python-modules/rsa { };
 
+  rsconnect-jupyter = callPackage ../development/python-modules/rsconnect-jupyter { };
+
   rsskey = callPackage ../development/python-modules/rsskey { };
 
   rst2ansi = callPackage ../development/python-modules/rst2ansi { };
@@ -10905,6 +10909,8 @@ self: super: with self; {
     inherit (pkgs) cmake llvmPackages qt5;
   });
 
+  shiny = callPackage ../development/python-modules/shiny { };
+
   shippai = callPackage ../development/python-modules/shippai { };
 
   shiv = callPackage ../development/python-modules/shiv { };
