From: "Victor Freire" <victor@freire.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sqlfluff: init at 0.6.0
Date: Thu, 10 Jun 2021 01:22:51 +0000
Message-ID: <126432.patch.ca529d19279f@nixpkgs.nixlore.dev>
In-Reply-To: <126432@nixpkgs.nixlore.dev>
References: <126432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126432/commits/ca529d19279f96c76bb4e391cd3636f1c659e86d
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlfluff/default.nix       | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlfluff/default.nix

diff --git a/pkgs/development/python-modules/sqlfluff/default.nix b/pkgs/development/python-modules/sqlfluff/default.nix
new file mode 100644
index 000000000000..fcf060881e21
--- /dev/null
+++ b/pkgs/development/python-modules/sqlfluff/default.nix
@@ -0,0 +1,55 @@
+{ stdenv
+, appdirs
+, buildPythonPackage
+, cached-property
+, click
+, colorama
+, configparser
+, diff_cover
+, fetchFromGitHub
+, isPy27
+, lib
+, oyaml
+, pathspec
+, pytest
+, pythonOlder
+, tblib
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "sqlfluff";
+  version = "0.6.0";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = version;
+    sha256 = "RW3+NpKZns3Jo1b3GfTymUE74pVoJi9f0zi4j4mUGiY=";
+  };
+
+  # ModuleNotFoundError: No module named 'dialects'
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    appdirs
+    cached-property
+    click
+    colorama
+    configparser
+    diff_cover
+    oyaml
+    pathspec
+    pytest
+    tblib
+    typing-extensions
+  ];
+
+  meta = with lib; {
+    homepage = "https://www.sqlfluff.com/";
+    description = "A SQL linter and auto-formatter for Humans";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ratsclub ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e284963befd..3e9db9c18769 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8010,6 +8010,8 @@ in {
 
   sqlalchemy-utils = callPackage ../development/python-modules/sqlalchemy-utils { };
 
+  sqlfluff = callPackage ../development/python-modules/sqlfluff { };
+
   sqlitedict = callPackage ../development/python-modules/sqlitedict { };
 
   sqlite-fts4 = callPackage ../development/python-modules/sqlite-fts4 { };
