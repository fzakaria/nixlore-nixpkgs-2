From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-lsp-ruff: init at 1.4.0
Date: Thu, 27 Apr 2023 06:53:39 +0000
Message-ID: <228465.patch.50ae9b46dd0c@nixpkgs.nixlore.dev>
In-Reply-To: <228465@nixpkgs.nixlore.dev>
References: <228465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228465/commits/50ae9b46dd0c3078cc98e1b67be5cc563a2319ac
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-lsp-ruff/default.nix               | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-lsp-ruff/default.nix

diff --git a/pkgs/development/python-modules/python-lsp-ruff/default.nix b/pkgs/development/python-modules/python-lsp-ruff/default.nix
new file mode 100644
index 000000000000..328af948a727
--- /dev/null
+++ b/pkgs/development/python-modules/python-lsp-ruff/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, pythonOlder
+, buildPythonPackage
+, fetchPypi
+, ruff
+, lsprotocol
+, python-lsp-server
+, tomli
+}:
+
+buildPythonPackage rec {
+  pname = "python-lsp-ruff";
+  version = "1.4.0";
+  format = "pyproject";
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "python-lsp-ruff";
+    sha256 = "sha256-TqTeQc/lT5DcPcJbZXbEiUGbYjFP8idpzdSZlXD59Y4=";
+  };
+
+  postPatch = ''
+    # ruff binary is used directly, the ruff python package is not needed
+    sed -i '/"ruff>=/d' pyproject.toml
+    sed -i 's|sys.executable, "-m", "ruff"|"${ruff}/bin/ruff"|' pylsp_ruff/plugin.py
+  '';
+
+  propagatedBuildInputs = [
+    lsprotocol
+    python-lsp-server
+  ] ++ lib.optionals (pythonOlder "3.11") [
+    tomli
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/python-lsp/python-lsp-ruff";
+    description = "Ruff linting plugin for pylsp";
+    changelog = "https://github.com/python-lsp/python-lsp-ruff/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ linsui ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0910ddca6a35..529e3b5f9e21 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9603,6 +9603,8 @@ self: super: with self; {
 
   python-lsp-jsonrpc = callPackage ../development/python-modules/python-lsp-jsonrpc { };
 
+  python-lsp-ruff = callPackage ../development/python-modules/python-lsp-ruff { };
+
   python-lsp-server = callPackage ../development/python-modules/python-lsp-server { };
 
   python-ly = callPackage ../development/python-modules/python-ly { };
