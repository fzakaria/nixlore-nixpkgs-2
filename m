From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python310Packages.nox: init at 2022.11.21
Date: Sat, 21 Jan 2023 10:32:51 +0000
Message-ID: <211901.patch.fcbf5bf653cb@nixpkgs.nixlore.dev>
In-Reply-To: <211901@nixpkgs.nixlore.dev>
References: <211901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211901/commits/fcbf5bf653cbce4ed35c492c12be8c4f354fec53
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nox/default.nix            | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/nox/default.nix

diff --git a/pkgs/development/python-modules/nox/default.nix b/pkgs/development/python-modules/nox/default.nix
new file mode 100644
index 000000000000..f12f2f1b5c57
--- /dev/null
+++ b/pkgs/development/python-modules/nox/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, flit-core
+, argcomplete
+, colorlog
+, packaging
+, virtualenv
+, pytestCheckHook
+, pytest-cov
+, jinja2
+, tox
+}:
+
+buildPythonPackage rec {
+  pname = "nox";
+  version = "2022.11.21";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "wntrblm";
+    repo = pname;
+    rev = version;
+    hash = "sha256-N70yBZyrtdQvgaJzkskG3goHit8eH0di9jHycuAwzfU=";
+  };
+
+  nativeBuildInputs = [
+    pytestCheckHook
+    pytest-cov
+  ];
+
+  propagatedBuildInputs = [
+    argcomplete
+    colorlog
+    packaging
+    virtualenv
+  ];
+
+  checkInputs = [
+    jinja2
+    tox
+  ];
+
+  meta = with lib; {
+    homepage = "https://nox.thea.codes/";
+    description = "Flexible test automation for Python";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 33f22478cbe0..8ce5080662a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6162,6 +6162,8 @@ self: super: with self; {
 
   nomadnet = callPackage ../development/python-modules/nomadnet { };
 
+  nox = callPackage ../development/python-modules/nox { };
+
   nanomsg-python = callPackage ../development/python-modules/nanomsg-python {
     inherit (pkgs) nanomsg;
   };
