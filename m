From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] austin-tui: init at 1.2.1
Date: Mon, 31 Oct 2022 18:38:04 +0000
Message-ID: <198825.patch.f30f8232d847@nixpkgs.nixlore.dev>
In-Reply-To: <198825@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825/commits/f30f8232d847f3406b3cd1c1a144bd83561d7f17
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/austin-tui/default.nix     | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/austin-tui/default.nix

diff --git a/pkgs/development/python-modules/austin-tui/default.nix b/pkgs/development/python-modules/austin-tui/default.nix
new file mode 100644
index 000000000000..54e994a3131f
--- /dev/null
+++ b/pkgs/development/python-modules/austin-tui/default.nix
@@ -0,0 +1,61 @@
+{ lib
+, buildPythonPackage
+
+, austin-python
+, fetchFromGitHub
+, importlib-resources
+, lxml
+, poetry-core
+, pytestCheckHook
+, pythonOlder
+, pythonRelaxDepsHook
+}:
+
+buildPythonPackage rec {
+  pname = "austin-tui";
+  version = "1.2.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "p403n1x87";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-S8K+Ys1PnFs8/7h1Z013xpEUVCEwVhJdZrEk07k56/M=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "poetry.masonry.api" "poetry.core.masonry.api" \
+      --replace 'version = "0.0.0"' 'version = "${version}"' \
+      --replace "^1.1.0*" "^1.1.0"
+  '';
+
+  nativeBuildInputs = [
+    poetry-core
+    pythonRelaxDepsHook
+  ];
+
+  propagatedBuildInputs = [
+    austin-python
+    importlib-resources
+    lxml
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonRelaxDeps = [ "importlib-resources" ];
+
+  pythonImportsCheck = [ "austin_tui" ];
+
+  meta = with lib; {
+    description = "The top-like text-based user interface for Austin";
+    homepage = "https://github.com/P403n1x87/austin-tui";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ delroth ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5d7d19bf9cc..f44138f5f9e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16311,6 +16311,8 @@ with pkgs;
 
   austin = callPackage ../development/tools/profiling/austin { };
 
+  austin-tui = with python3Packages; toPythonApplication austin-tui;
+
   automaticcomponenttoolkit = callPackage ../development/tools/misc/automaticcomponenttoolkit { };
 
   aviator = callPackage ../development/tools/misc/aviator { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d1611d0af892..e5cc743df449 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -754,6 +754,8 @@ self: super: with self; {
 
   austin-python = callPackage ../development/python-modules/austin-python { };
 
+  austin-tui = callPackage ../development/python-modules/austin-tui { };
+
   autarco = callPackage ../development/python-modules/autarco { };
 
   auth0-python = callPackage ../development/python-modules/auth0-python { };
