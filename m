From: "Surya Teja" <94suryateja@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add random password generator Nix package
Date: Tue, 13 Jul 2021 06:09:41 +0000
Message-ID: <130067.patch.bc740a89b1b8@nixpkgs.nixlore.dev>
In-Reply-To: <130067@nixpkgs.nixlore.dev>
References: <130067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130067/commits/bc740a89b1b8c98bb4e799a09081b82c16c5715b
X-GitHub-Login: suryasr007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../random-password-generator/default.nix      | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 pkgs/development/python-modules/random-password-generator/default.nix

diff --git a/pkgs/development/python-modules/random-password-generator/default.nix b/pkgs/development/python-modules/random-password-generator/default.nix
new file mode 100644
index 000000000000..75bc78d72dd6
--- /dev/null
+++ b/pkgs/development/python-modules/random-password-generator/default.nix
@@ -0,0 +1,18 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "random-password-generator";
+  version = "2.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0hwx6l72zl04lp4mjbm4mrhngcqwf1i8z567dc4jrp8g8b0f5a6q";
+  };
+
+  meta = with lib; {
+    description = "A minimal and custom random password generator for python";
+    homepage = "https://github.com/suryasr007/random-password-generator";
+    license = licenses.mit;
+    maintainers = with maintainers; [ suryasr007 ];
+  };
+}
