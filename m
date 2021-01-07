From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python2Packages.idna: freeze at 2.10, enable tests
Date: Thu, 07 Jan 2021 12:47:45 +0000
Message-ID: <108664.patch.8a312e40dffb@nixpkgs.nixlore.dev>
In-Reply-To: <108664@nixpkgs.nixlore.dev>
References: <108664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108664/commits/8a312e40dffb0d5947b742abcab49ecf9a1d2355
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/idna/2.10.nix | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  5 +++-
 2 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/idna/2.10.nix

diff --git a/pkgs/development/python-modules/idna/2.10.nix b/pkgs/development/python-modules/idna/2.10.nix
new file mode 100644
index 000000000000..d59e55bd8d7a
--- /dev/null
+++ b/pkgs/development/python-modules/idna/2.10.nix
@@ -0,0 +1,24 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+, isPy27
+}:
+
+buildPythonPackage rec {
+  pname = "idna";
+  version = "2.10";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1xmk3s92d2vq42684p61wixfmh3qpr2mw762w0n6662vhlpqf1xk";
+  };
+
+  checkInput = [ pytestCheckHook ];
+
+  meta = {
+    homepage = "https://github.com/kjd/idna/";
+    description = "Internationalized Domain Names in Applications (IDNA)";
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 469f027270f1..a31cdd2a7892 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2962,7 +2962,10 @@ in {
 
   identify = callPackage ../development/python-modules/identify { };
 
-  idna = callPackage ../development/python-modules/idna { };
+  idna = if isPy27 then
+    callPackage ../development/python-modules/idna/2.10.nix { }
+  else
+    callPackage ../development/python-modules/idna { };
 
   idna-ssl = callPackage ../development/python-modules/idna-ssl { };
 
