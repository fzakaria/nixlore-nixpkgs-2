From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ruff-lsp: init at 0.0.5
Date: Thu, 22 Dec 2022 13:20:30 +0000
Message-ID: <207250.patch.d5af2d90f6d4@nixpkgs.nixlore.dev>
In-Reply-To: <207250@nixpkgs.nixlore.dev>
References: <207250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207250/commits/d5af2d90f6d4e259b94b7bf3d0bce6dc7f18144f
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ruff-lsp/default.nix       | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/ruff-lsp/default.nix

diff --git a/pkgs/development/python-modules/ruff-lsp/default.nix b/pkgs/development/python-modules/ruff-lsp/default.nix
new file mode 100644
index 000000000000..91de0a841c9d
--- /dev/null
+++ b/pkgs/development/python-modules/ruff-lsp/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, poetry-core
+, ruff
+, pygls
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "ruff-lsp";
+  version = "0.0.5";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "charliermarsh";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-23pGHF8OGxRXlHVUYlHllccMJULqNdksKX8mzNx4MC8=";
+  };
+
+  postPatch = ''
+    # ruff is used as a binary, not imported as a python module
+    substituteInPlace pyproject.toml --replace 'ruff = ">0.0.150"' ""
+  '';
+
+  nativeBuildInputs = [ poetry-core ];
+
+  propagatedBuildInputs = [ pygls ruff typing-extensions ];
+
+  pythonImportsCheck = [ "ruff_lsp" ];
+
+  meta = with lib; {
+    description = "A Language Server Protocol implementation for Ruff";
+    homepage = "https://github.com/charliermarsh/ruff-lsp";
+    license = licenses.mit;
+    maintainers = with maintainers; [ cpcloud ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00859f192bdd..306be114a38b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9991,6 +9991,8 @@ self: super: with self; {
 
   rubymarshal = callPackage ../development/python-modules/rubymarshal { };
 
+  ruff-lsp = callPackage ../development/python-modules/ruff-lsp { };
+
   ruffus = callPackage ../development/python-modules/ruffus { };
 
   runway-python = callPackage ../development/python-modules/runway-python { };
