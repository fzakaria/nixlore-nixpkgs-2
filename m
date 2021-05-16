From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python2Packages.pymysql: reinit at 0.10.1
Date: Sun, 16 May 2021 23:01:40 +0000
Message-ID: <123300.patch.d0b79fdedba9@nixpkgs.nixlore.dev>
In-Reply-To: <123300@nixpkgs.nixlore.dev>
References: <123300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123300/commits/d0b79fdedba9724cabaaa3ac7931b84838611e66
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymysql/0.nix | 27 +++++++++++++++++++
 pkgs/top-level/python2-packages.nix           |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymysql/0.nix

diff --git a/pkgs/development/python-modules/pymysql/0.nix b/pkgs/development/python-modules/pymysql/0.nix
new file mode 100644
index 000000000000..c243bf8f9540
--- /dev/null
+++ b/pkgs/development/python-modules/pymysql/0.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, cryptography
+}:
+
+buildPythonPackage rec {
+  pname = "PyMySQL";
+  version = "0.10.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "263040d2779a3b84930f7ac9da5132be0fefcd6f453a885756656103f8ee1fdd";
+  };
+
+  propagatedBuildInputs = [ cryptography ];
+
+  # Wants to connect to MySQL
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Pure Python MySQL Client";
+    homepage = "https://github.com/PyMySQL/PyMySQL";
+    license = licenses.mit;
+    maintainers = [ maintainers.kalbasit ];
+  };
+}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 9eae7555ea45..971e36d37e5d 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -443,6 +443,8 @@ with self; with super; {
 
   pylint = callPackage ../development/python-modules/pylint/1.9.nix { };
 
+  pymysql = callPackage ../development/python-modules/pymysql/0.nix { };
+
   pyobjc = if stdenv.isDarwin then
     callPackage ../development/python-modules/pyobjc { }
   else
