From: "johnpyp" <20625636+johnpyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clickhouse-cli: init at 0.3.6
Date: Sun, 12 Jul 2020 21:12:37 +0000
Message-ID: <93023.patch.947b742a8b4f@nixpkgs.nixlore.dev>
In-Reply-To: <93023@nixpkgs.nixlore.dev>
References: <93023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93023/commits/947b742a8b4fffcb4ad139fa0f4f223de01d6564
X-GitHub-Login: johnpyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/clickhouse-cli/default.nix | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/tools/database/clickhouse-cli/default.nix

diff --git a/pkgs/development/tools/database/clickhouse-cli/default.nix b/pkgs/development/tools/database/clickhouse-cli/default.nix
new file mode 100644
index 000000000000..169ee3a5c92f
--- /dev/null
+++ b/pkgs/development/tools/database/clickhouse-cli/default.nix
@@ -0,0 +1,32 @@
+{ lib, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "clickhouse-cli";
+  version = "0.3.6";
+
+  disabled = python3Packages.isPy27;
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "0w3bzfnmh90zywbrvzxxh9bfwf92whhx24mywa6d6iix01vmcf7v";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    click
+    prompt_toolkit
+    pygments
+    requests
+    sqlparse
+  ];
+
+  checkPhase = ''
+    $out/bin/clickhouse-cli --help > /dev/null
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/hatarist/clickhouse-cli";
+    description = "A third-party client for the Clickhouse DBMS server.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ johnpyp ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97114ad14f18..02531bab38b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15790,6 +15790,8 @@ in
     inherit (llvmPackages_9) clang-unwrapped lld lldClang llvm;
   };
 
+  clickhouse-cli = callPackage ../development/tools/database/clickhouse-cli { };
+
   couchdb = callPackage ../servers/http/couchdb {
     spidermonkey = spidermonkey_1_8_5;
     sphinx = python27Packages.sphinx;
