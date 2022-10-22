From: "Peter Pentchev" <roam@ringlet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.trivver: init at 2.2.2
Date: Sat, 22 Oct 2022 23:02:11 +0000
Message-ID: <197288.patch.3b5ffabd4fbe@nixpkgs.nixlore.dev>
In-Reply-To: <197288@nixpkgs.nixlore.dev>
References: <197288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197288/commits/3b5ffabd4fbe692ed022c3efae49c76dad274bd1
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trivver/default.nix        | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/trivver/default.nix

diff --git a/pkgs/development/python-modules/trivver/default.nix b/pkgs/development/python-modules/trivver/default.nix
new file mode 100644
index 000000000000..dc4a313e09b8
--- /dev/null
+++ b/pkgs/development/python-modules/trivver/default.nix
@@ -0,0 +1,40 @@
+{ buildPythonPackage
+, fetchFromGitLab
+, lib
+, ddt
+, pytestCheckHook
+, setuptools
+}:
+
+let
+  trivver = buildPythonPackage rec {
+    pname = "trivver";
+    version = "2.2.2";
+    format = "pyproject";
+
+    src = fetchFromGitLab {
+      owner = "ppentchev";
+      repo = "python-trivver";
+      rev = "release/${version}";
+      sha256 = "Qh9tg7CCYLSfogYEJLpfBG0y3jF1jIjhD0Y0XvGo/VQ=";
+    };
+
+    meta = with lib; {
+      homepage = "https://gitlab.com/ppentchev/python-trivver";
+      description = " Compare package versions in all their varied glory";
+      license = licenses.bsd2;
+      maintainers = with maintainers; [ ppentchev ];
+    };
+
+    propagatedBuildInputs = [
+      setuptools
+    ];
+
+    checkInputs = [
+      ddt
+      pytestCheckHook
+    ];
+    pythonImportsCheck = [ "trivver" ];
+  };
+in
+trivver
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e9e2fb7083d..ef46907fa75c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12228,6 +12228,8 @@ self: super: with self; {
 
   trio-websocket = callPackage ../development/python-modules/trio-websocket { };
 
+  trivver = callPackage ../development/python-modules/trivver { };
+
   troposphere = callPackage ../development/python-modules/troposphere { };
 
   trove-classifiers = callPackage ../development/python-modules/trove-classifiers { };
