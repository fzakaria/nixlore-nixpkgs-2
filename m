From: "nviets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.htmltools: init at 0.2.1
Date: Wed, 10 May 2023 23:38:57 +0000
Message-ID: <231189.patch.66069cb088a5@nixpkgs.nixlore.dev>
In-Reply-To: <231189@nixpkgs.nixlore.dev>
References: <231189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231189/commits/66069cb088a5871968a773401648eacf2fe388e0
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/htmltools/default.nix      | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/htmltools/default.nix

diff --git a/pkgs/development/python-modules/htmltools/default.nix b/pkgs/development/python-modules/htmltools/default.nix
new file mode 100644
index 000000000000..7db3f5948d9e
--- /dev/null
+++ b/pkgs/development/python-modules/htmltools/default.nix
@@ -0,0 +1,61 @@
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
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6df7c8b16581..18e8d2459273 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4683,6 +4683,8 @@ self: super: with self; {
 
   htmlmin = callPackage ../development/python-modules/htmlmin { };
 
+  htmltools = callPackage ../development/python-modules/htmltools { };
+
   html-sanitizer = callPackage ../development/python-modules/html-sanitizer { };
 
   html-text = callPackage ../development/python-modules/html-text { };
