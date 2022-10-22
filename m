From: "Peter Pentchev" <roam@ringlet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.utf8-locale: init at 1.0.0
Date: Sat, 22 Oct 2022 23:02:14 +0000
Message-ID: <197288.patch.77f737d00066@nixpkgs.nixlore.dev>
In-Reply-To: <197288@nixpkgs.nixlore.dev>
References: <197288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197288/commits/77f737d0006616b6a55d2acef59e66c4b5ca4ddd
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/utf8-locale/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/utf8-locale/default.nix

diff --git a/pkgs/development/python-modules/utf8-locale/default.nix b/pkgs/development/python-modules/utf8-locale/default.nix
new file mode 100644
index 000000000000..6008404c982b
--- /dev/null
+++ b/pkgs/development/python-modules/utf8-locale/default.nix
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
+  utf8-locale = buildPythonPackage rec {
+    pname = "utf8-locale";
+    version = "1.0.0";
+    format = "pyproject";
+
+    src = fetchFromGitLab {
+      owner = "ppentchev";
+      repo = "utf8-locale";
+      rev = "release/${version}";
+      sha256 = "VI9/8RMjFId6+IBz6ySZW0NFLVPSxcT0zzFDUkkRlng=";
+    };
+
+    meta = with lib; {
+      homepage = "https://devel.ringlet.net/devel/utf8-locale/";
+      description = "Detect a UTF-8-capable locale for running programs in";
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
+    pythonImportsCheck = [ "utf8_locale" ];
+  };
+in
+utf8-locale
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9f39e7a54cdf..f1ea8890a811 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12582,6 +12582,8 @@ self: super: with self; {
 
   ush = callPackage ../development/python-modules/ush { };
 
+  utf8-locale = callPackage ../development/python-modules/utf8-locale { };
+
   utils = callPackage ../development/python-modules/utils { };
 
   uuid = callPackage ../development/python-modules/uuid { };
