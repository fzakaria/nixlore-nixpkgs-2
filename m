From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] x-wr-timezone: init at 0.0.5
Date: Tue, 01 Nov 2022 19:51:56 +0000
Message-ID: <199034.patch.58638cefbc17@nixpkgs.nixlore.dev>
In-Reply-To: <199034@nixpkgs.nixlore.dev>
References: <199034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199034/commits/58638cefbc172bb1666069b4c56539938b968d13
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/x-wr-timezone/default.nix  | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/x-wr-timezone/default.nix

diff --git a/pkgs/development/python-modules/x-wr-timezone/default.nix b/pkgs/development/python-modules/x-wr-timezone/default.nix
new file mode 100644
index 000000000000..59b51bf31004
--- /dev/null
+++ b/pkgs/development/python-modules/x-wr-timezone/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, icalendar
+, pytz
+, restructuredtext_lint
+, pygments
+}:
+
+buildPythonPackage rec {
+  pname = "x-wr-timezone";
+  version = "0.0.5";
+
+  src = fetchFromGitHub {
+    owner = "niccokunzmann";
+    repo = "x-wr-timezone";
+    rev = "v${version}";
+    sha256 = "164svlsz66wq9wpcsbjjs2xqrgj8a9f156vrdlc4h8zrlsml0j5x";
+  };
+
+  propagatedBuildInputs = [
+    icalendar
+    pytz
+  ];
+
+  pythonImportsCheck = [ "x_wr_timezone" ];
+
+  checkInputs = [
+    pytestCheckHook
+    restructuredtext_lint
+    pygments
+  ];
+
+  disabledTestPaths = [
+    "test/test_command_line.py"
+  ];
+
+  meta = {
+    description = "Handling of non-standard X-WR-TIMEZONE icalendar property in Python and Command Line";
+    homepage = "https://github.com/niccokunzmann/x-wr-timezone";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ swflint ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 30548a9af37f..54610ce1fc3b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11937,6 +11937,8 @@ self: super: with self; {
   };
 
 
+  x-wr-timezone = callPackage ../development/python-modules/x-wr-timezone { };
+
   x11_hash = callPackage ../development/python-modules/x11_hash { };
 
   x256 = callPackage ../development/python-modules/x256 { };
