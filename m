From: "Peter Pentchev" <roam@ringlet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.parse-stages: init at 0.1.4
Date: Sat, 22 Oct 2022 23:02:15 +0000
Message-ID: <197288.patch.df1ee690cee6@nixpkgs.nixlore.dev>
In-Reply-To: <197288@nixpkgs.nixlore.dev>
References: <197288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197288/commits/df1ee690cee6aa000999b91c5cd1c9db85c0c297
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/parse-stages/default.nix   | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/parse-stages/default.nix

diff --git a/pkgs/development/python-modules/parse-stages/default.nix b/pkgs/development/python-modules/parse-stages/default.nix
new file mode 100644
index 000000000000..30d82381183f
--- /dev/null
+++ b/pkgs/development/python-modules/parse-stages/default.nix
@@ -0,0 +1,42 @@
+{ buildPythonPackage
+, fetchFromGitLab
+, lib
+, pytestCheckHook
+, hatchling
+, hatch-requirements-txt
+, pyparsing
+}:
+
+let
+  parse-stages = buildPythonPackage rec {
+    pname = "parse-stages";
+    version = "0.1.4";
+    format = "pyproject";
+
+    src = fetchFromGitLab {
+      owner = "ppentchev";
+      repo = "parse-stages";
+      rev = "release/${version}";
+      sha256 = "03pcPOLkk2gJdLe5RZzfIK2jzFtyrSB51r3CE5DdSuc=";
+    };
+
+    meta = with lib; {
+      homepage = "https://devel.ringlet.net/devel/parse-stages/";
+      description = "Parse a mini-language for selecting objects by tag or name";
+      license = licenses.bsd2;
+      maintainers = with maintainers; [ ppentchev ];
+    };
+
+    propagatedBuildInputs = [
+      hatchling
+      hatch-requirements-txt
+      pyparsing
+    ];
+
+    checkInputs = [
+      pytestCheckHook
+    ];
+    pythonImportsCheck = [ "parse_stages" ];
+  };
+in
+parse-stages
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f1ea8890a811..1f81ab3d814b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7219,6 +7219,8 @@ self: super: with self; {
 
   parsel = callPackage ../development/python-modules/parsel { };
 
+  parse-stages = callPackage ../development/python-modules/parse-stages { };
+
   parse-type = callPackage ../development/python-modules/parse-type { };
 
   parsimonious = callPackage ../development/python-modules/parsimonious { };
