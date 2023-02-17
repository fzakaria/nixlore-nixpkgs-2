From: "ruby0b" <106119328+ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruff-lsp: init at 0.0.18
Date: Fri, 17 Feb 2023 18:39:42 +0000
Message-ID: <216841.patch.000babf8839c@nixpkgs.nixlore.dev>
In-Reply-To: <216841@nixpkgs.nixlore.dev>
References: <216841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216841/commits/000babf8839c07aecd191ddaed2edf8755481538
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ruff-lsp/default.nix       | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/ruff-lsp/default.nix

diff --git a/pkgs/development/python-modules/ruff-lsp/default.nix b/pkgs/development/python-modules/ruff-lsp/default.nix
new file mode 100644
index 000000000000..97543704b29d
--- /dev/null
+++ b/pkgs/development/python-modules/ruff-lsp/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, fetchPypi
+, ruff
+, pythonOlder
+, buildPythonPackage
+, hatchling
+, pygls
+, typing-extensions
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  pname = "ruff-lsp";
+  version = "0.0.18";
+
+  disabled = pythonOlder "3.7";
+
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "ruff_lsp";
+    sha256 = "sha256-GNOrEQcErJnFb7vESOB0eXmQYp1PCRPJF75YKRawLIc=";
+  };
+
+  propagatedBuildInputs = [ hatchling pygls ruff typing-extensions ];
+
+  meta = with lib; {
+    description = "A Language Server Protocol implementation for Ruff";
+    homepage = "https://github.com/charliermarsh/ruff-lsp";
+    changelog = "https://github.com/charliermarsh/ruff-lsp/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ruby0b ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6c7aa21b677..31204f3dfe2f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38049,6 +38049,8 @@ with pkgs;
 
   ruff = callPackage ../development/tools/ruff { };
 
+  ruff-lsp = with python3Packages; toPythonApplication ruff-lsp;
+
   sam-ba = callPackage ../tools/misc/sam-ba { };
 
   sndio = callPackage ../misc/sndio { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac51ac33c2a3..33c99f902fa4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10237,6 +10237,8 @@ self: super: with self; {
 
   ruff = callPackage ../development/python-modules/ruff { };
 
+  ruff-lsp = callPackage ../development/python-modules/ruff-lsp { };
+
   ruffus = callPackage ../development/python-modules/ruffus { };
 
   runway-python = callPackage ../development/python-modules/runway-python { };
