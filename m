From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iniconfig: init at 1.0.1
Date: Wed, 19 Aug 2020 04:28:42 +0000
Message-ID: <95782.patch.fd91f11176ed@nixpkgs.nixlore.dev>
In-Reply-To: <95782@nixpkgs.nixlore.dev>
References: <95782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95782/commits/fd91f11176ed2c1b7910782f3058a0381284dabe
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/iniconfig/default.nix      | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/iniconfig/default.nix

diff --git a/pkgs/development/python-modules/iniconfig/default.nix b/pkgs/development/python-modules/iniconfig/default.nix
new file mode 100644
index 000000000000..518c31405c79
--- /dev/null
+++ b/pkgs/development/python-modules/iniconfig/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildPythonPackage, fetchPypi, py }:
+
+buildPythonPackage rec {
+  version = "1.0.1";
+  pname = "iniconfig";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0s9z9n4603fdpv2vzh6ddzfgsjmb09n6qalkjl2xwrss6n4jzyg5";
+  };
+
+  buildInputs = [ py ];
+
+  # Do not test with pytest because it creates an infinite loop as pytest depends on iniconfig.
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "http://github.com/RonnyPfannschmidt/iniconfig";
+    description = "Simple parsing of ini files";
+    maintainers = with maintainers; [ dasj19 ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b616af06c7f..19602b07ae87 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3234,6 +3234,8 @@ in {
 
   itypes = callPackage ../development/python-modules/itypes { };
 
+  iniconfig = callPackage ../development/python-modules/iniconfig { };
+
   iniparse = callPackage ../development/python-modules/iniparse { };
 
   intreehooks = callPackage ../development/python-modules/intreehooks { };
