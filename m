From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.types-pyopenssl: init at 23.0.0.4
Date: Sun, 19 Mar 2023 08:18:31 +0000
Message-ID: <221974.patch.018143e394a2@nixpkgs.nixlore.dev>
In-Reply-To: <221974@nixpkgs.nixlore.dev>
References: <221974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221974/commits/018143e394a220479cdd9d48557d2d0e3f87a085
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 .../types-pyopenssl/default.nix               | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/types-pyopenssl/default.nix

diff --git a/pkgs/development/python-modules/types-pyopenssl/default.nix b/pkgs/development/python-modules/types-pyopenssl/default.nix
new file mode 100644
index 000000000000..2c6dc21c478d
--- /dev/null
+++ b/pkgs/development/python-modules/types-pyopenssl/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, cryptography
+}:
+
+buildPythonPackage rec {
+  pname = "types-pyopenssl";
+  version = "23.0.0.4";
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "types-pyOpenSSL";
+    inherit version;
+    hash = "sha256-izVQtuGdUc54qr1ySw2OvZYggaX86V5/haWS3828Fr8=";
+  };
+
+  propagatedBuildInputs = [
+    cryptography
+  ];
+
+  # Module doesn't have tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "OpenSSL-stubs"
+  ];
+
+  meta = with lib; {
+    description = "Typing stubs for pyopenssl";
+    homepage = "https://github.com/python/typeshed";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ gador ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d900cef9ec56..1c05573fcca2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12017,6 +12017,8 @@ self: super: with self; {
 
   types-psutil = callPackage ../development/python-modules/types-psutil { };
 
+  types-pyopenssl = callPackage ../development/python-modules/types-pyopenssl { };
+
   types-python-dateutil = callPackage ../development/python-modules/types-python-dateutil { };
 
   types-pytz = callPackage ../development/python-modules/types-pytz { };
