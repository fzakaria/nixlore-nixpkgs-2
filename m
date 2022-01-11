From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python2Packages.iso8601: init at 0.1.16
Date: Tue, 11 Jan 2022 21:08:00 +0000
Message-ID: <154653.patch.ae32636f4507@nixpkgs.nixlore.dev>
In-Reply-To: <154653@nixpkgs.nixlore.dev>
References: <154653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154653/commits/ae32636f4507b39e4af641df07c23ece9b481638
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iso8601/0.nix | 30 +++++++++++++++++++
 pkgs/top-level/python2-packages.nix           |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/iso8601/0.nix

diff --git a/pkgs/development/python-modules/iso8601/0.nix b/pkgs/development/python-modules/iso8601/0.nix
new file mode 100644
index 000000000000..3a255ac047e5
--- /dev/null
+++ b/pkgs/development/python-modules/iso8601/0.nix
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
index 14fa15033e30..dc7f5e19c31c 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -52,6 +52,8 @@ with self; with super; {
 
   ipaddr = callPackage ../development/python-modules/ipaddr { };
 
+  iso8601 = callPackage ../development/python-modules/iso8601/0.nix { };
+
   itsdangerous = callPackage ../development/python-modules/itsdangerous/1.nix { };
 
   jinja2 = callPackage ../development/python-modules/jinja2/2.nix { };
