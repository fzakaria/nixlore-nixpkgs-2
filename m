From: "Peter Pentchev" <roam@ringlet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.test-stages: init at 0.1.2
Date: Sat, 22 Oct 2022 23:02:17 +0000
Message-ID: <197288.patch.0cddf3bd8193@nixpkgs.nixlore.dev>
In-Reply-To: <197288@nixpkgs.nixlore.dev>
References: <197288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197288/commits/0cddf3bd8193c101dfaf7f46c72a812db2d8b4f4
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/test-stages/default.nix    | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/test-stages/default.nix

diff --git a/pkgs/development/python-modules/test-stages/default.nix b/pkgs/development/python-modules/test-stages/default.nix
new file mode 100644
index 000000000000..696793274d24
--- /dev/null
+++ b/pkgs/development/python-modules/test-stages/default.nix
@@ -0,0 +1,63 @@
+{ buildPythonPackage
+, fetchFromGitLab
+, lib
+, pytestCheckHook
+
+, hatchling
+, hatch-requirements-txt
+
+, click
+, distlib
+, parse-stages
+, pyparsing
+, utf8-locale
+
+, contextlib-chdir
+, tox
+}:
+
+let
+  test-stages = buildPythonPackage rec {
+    pname = "test-stages";
+    version = "0.1.2";
+    format = "pyproject";
+
+    src = fetchFromGitLab {
+      owner = "ppentchev";
+      repo = "test-stages";
+      rev = "release/${version}";
+      sha256 = "9EvDJRFu/9pRqT2tdjA0RP2W8BAZt6Yc+V1FjvPmov4=";
+    };
+
+    meta = with lib; {
+      homepage = "https://devel.ringlet.net/devel/test-stages/";
+      description = "Group Tox, Nox, etc environments into stages, run them in parallel";
+      license = licenses.bsd2;
+      maintainers = with maintainers; [ ppentchev ];
+    };
+
+    propagatedBuildInputs = [
+      hatchling
+      hatch-requirements-txt
+
+      click
+      distlib
+      parse-stages
+      pyparsing
+      utf8-locale
+
+      contextlib-chdir
+      tox
+    ];
+
+    checkInputs = [
+      pytestCheckHook
+    ];
+    pythonImportsCheck = [
+      "test_stages"
+      "test_stages.tox_stages.__main__"
+      "tox_trivtags"
+    ];
+  };
+in
+test-stages
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 181c720a7aaa..398df9e9cd84 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11908,6 +11908,8 @@ self: super: with self; {
 
   testscenarios = callPackage ../development/python-modules/testscenarios { };
 
+  test-stages = callPackage ../development/python-modules/test-stages { };
+
   testtools = callPackage ../development/python-modules/testtools { };
 
   test-tube = callPackage ../development/python-modules/test-tube { };
