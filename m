From: "EuAndreh" <eu@euandre.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pymd4c: init at 0.4.6.0b1
Date: Tue, 03 Nov 2020 21:15:09 +0000
Message-ID: <102668.patch.8301ae9f7b67@nixpkgs.nixlore.dev>
In-Reply-To: <102668@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668/commits/8301ae9f7b673b159a0766a62073f6fa38317f45
X-GitHub-Login: EuAndreh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymd4c/default.nix         | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymd4c/default.nix

diff --git a/pkgs/development/python-modules/pymd4c/default.nix b/pkgs/development/python-modules/pymd4c/default.nix
new file mode 100644
index 000000000000..c7e1a66bd5cb
--- /dev/null
+++ b/pkgs/development/python-modules/pymd4c/default.nix
@@ -0,0 +1,33 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, md4c
+, pkg-config  # pkgs
+, pkgconfig   # pythonPackages
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "pymd4c";
+  version = "0.4.6.0b1";
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "07s3arn85ri92im6x3ipljdmrxmpik7irs06i6lm17j1x6j9841d";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  propagatedBuildInputs = [ md4c pkgconfig ];
+
+  # package does not contain any test
+  doCheck = false;
+  pythonImportsCheck = [ "md4c" ];
+
+  meta = with stdenv.lib; {
+    description = "Python bindings for MD4C";
+    homepage = "https://github.com/dominickpastore/pymd4c";
+    license = licenses.mit;
+    maintainers = with maintainers; [ euandreh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 195fee99a907..2615bbc87706 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5534,6 +5534,10 @@ in {
 
   pymc3 = callPackage ../development/python-modules/pymc3 { };
 
+  pymd4c = callPackage ../development/python-modules/pymd4c {
+    inherit (pkgs) pkg-config;
+  };
+
   pymediainfo = callPackage ../development/python-modules/pymediainfo { };
 
   pymeeus = callPackage ../development/python-modules/pymeeus { };
