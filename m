From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python2Packages.iso8601: init at 0.1.16
Date: Tue, 01 Feb 2022 18:36:05 +0000
Message-ID: <157733.patch.0823b524257f@nixpkgs.nixlore.dev>
In-Reply-To: <157733@nixpkgs.nixlore.dev>
References: <157733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157733/commits/0823b524257f2623a38da76274d5658bf2a431ea
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/iso8601/default.nix       | 30 +++++++++++++++++++
 pkgs/top-level/python2-packages.nix           |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python2-modules/iso8601/default.nix

diff --git a/pkgs/development/python2-modules/iso8601/default.nix b/pkgs/development/python2-modules/iso8601/default.nix
new file mode 100644
index 000000000000..3a255ac047e5
--- /dev/null
+++ b/pkgs/development/python2-modules/iso8601/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "iso8601";
+  version = "0.1.16";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-NlMvd8yABZTo8WZB7a5/G695MvBdjlCFRblfxTxtyFs=";
+  };
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [ "iso8601" ];
+
+  pythonImportsCheck = [ "iso8601" ];
+
+  meta = with lib; {
+    description = "Simple module to parse ISO 8601 dates";
+    homepage = "https://pyiso8601.readthedocs.io/";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 4a15b64da09f..1fac4ac2a9a0 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -54,6 +54,8 @@ with self; with super; {
 
   ipaddr = callPackage ../development/python2-modules/ipaddr { };
 
+  iso8601 = callPackage ../development/python2-modules/iso8601 { };
+
   itsdangerous = callPackage ../development/python2-modules/itsdangerous { };
 
   jinja2 = callPackage ../development/python2-modules/jinja2 { };
