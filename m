From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.jurigged: init at 0.4.1
Date: Mon, 24 Jan 2022 20:32:58 +0000
Message-ID: <156598.patch.0a7be917809c@nixpkgs.nixlore.dev>
In-Reply-To: <156598@nixpkgs.nixlore.dev>
References: <156598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156598/commits/0a7be917809c076aed51c6d2c13bcc3607c6bda6
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jurigged/default.nix       | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/jurigged/default.nix

diff --git a/pkgs/development/python-modules/jurigged/default.nix b/pkgs/development/python-modules/jurigged/default.nix
new file mode 100644
index 000000000000..a82e809551c1
--- /dev/null
+++ b/pkgs/development/python-modules/jurigged/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, pythonAtLeast
+, fetchPypi
+, blessed
+, codefind
+, ovld
+, watchdog
+, giving
+, rich
+, hrepr
+}:
+
+buildPythonPackage rec {
+  pname = "jurigged";
+  version = "0.4.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-hcVGI2rfTByveIb7bkuLfZ8Ifuz+3GtxaVRESU195v8=";
+  };
+
+  propagatedBuildInputs = [
+    blessed
+    codefind
+    ovld
+    watchdog
+    giving
+    rich
+    hrepr
+  ];
+
+  meta = with lib; {
+    description = "Hot reloading for Python";
+    homepage = "https://github.com/breuleux/jurigged";
+    license = licenses.mit;
+    maintainers = with maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3384b2d74cba..cae0da385b99 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4299,6 +4299,8 @@ in {
 
   jupytext = callPackage ../development/python-modules/jupytext { };
 
+  jurigged = callPackage ../development/python-modules/jurigged { };
+
   justbackoff = callPackage ../development/python-modules/justbackoff { };
 
   jwcrypto = callPackage ../development/python-modules/jwcrypto { };
