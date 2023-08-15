From: "Aldwin Vlasblom" <aldwin@avaq.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python310Packages.bce-python-sdk: init at 0.8.87
Date: Tue, 15 Aug 2023 08:52:15 +0000
Message-ID: <249297.patch.c746d37b5dff@nixpkgs.nixlore.dev>
In-Reply-To: <249297@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297/commits/c746d37b5dffe629f9b6e3bedaf7ca1c2c2c6801
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bce-python-sdk/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/bce-python-sdk/default.nix

diff --git a/pkgs/development/python-modules/bce-python-sdk/default.nix b/pkgs/development/python-modules/bce-python-sdk/default.nix
new file mode 100644
index 000000000000..d85bdf136204
--- /dev/null
+++ b/pkgs/development/python-modules/bce-python-sdk/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, future
+, pycryptodome
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "bce-python-sdk";
+  version = "0.8.87";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-vgTf1HiD/R/1m24zq/vB+Dt2KzacfwePrfe1q0jB0qk=";
+  };
+
+  propagatedBuildInputs = [
+    future
+    pycryptodome
+    six
+  ];
+
+  # there is no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "baidubce" ];
+
+  meta = with lib; {
+    description = "Baidu Cloud Engine Python SDK";
+    homepage = "http://bce.baidu.com/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ happysalada ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1f4c896b79a7..ded8609a3c0d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1275,6 +1275,8 @@ self: super: with self; {
 
   bcdoc = callPackage ../development/python-modules/bcdoc { };
 
+  bce-python-sdk = callPackage ../development/python-modules/bce-python-sdk { };
+
   bcf = callPackage ../development/python-modules/bcf { };
 
   bcg = callPackage ../development/python-modules/bcg { };
