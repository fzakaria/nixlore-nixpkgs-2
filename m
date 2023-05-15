From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/46] dfwinreg: init at 20221218
Date: Mon, 15 May 2023 13:31:34 +0000
Message-ID: <232046.patch.ff8673830060@nixpkgs.nixlore.dev>
In-Reply-To: <232046@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046/commits/ff867383006021efd2b38615e8de3633c22e4b17
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dfwinreg/default.nix       | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/dfwinreg/default.nix

diff --git a/pkgs/development/python-modules/dfwinreg/default.nix b/pkgs/development/python-modules/dfwinreg/default.nix
new file mode 100644
index 000000000000..a27d6d9c7bde
--- /dev/null
+++ b/pkgs/development/python-modules/dfwinreg/default.nix
@@ -0,0 +1,39 @@
+{ buildPythonPackage
+, dfdatetime
+, dtfabric
+, fetchPypi
+, lib
+, libcreg-python
+, libregf-python
+, pyyaml
+}:
+
+buildPythonPackage rec {
+  pname = "dfwinreg";
+
+  version = "20221218";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-qY49wRXGuK86lE12pJz17AxbKg+oAD2sXXy8eLS3LS0=";
+  };
+
+  propagatedBuildInputs = [
+    dfdatetime
+    dtfabric
+    libcreg-python
+    libregf-python
+    pyyaml
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "dfWinReg, or Digital Forensics Windows Registry, provides read-only access to Windows Registry objects.";
+    downloadPage = "https://github.com/log2timeline/dfwinreg/releases";
+    homepage = "https://github.com/log2timeline/dfwinreg";
+    license = licenses.asl20;
+    maintainers = [ maintainers.jayrovacsek ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 72f382274432..4c240ae6d304 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2480,6 +2480,8 @@ self: super: with self; {
 
   dfdatetime = callPackage ../development/python-modules/dfdatetime { };
 
+  dfwinreg = callPackage ../development/python-modules/dfwinreg { };
+
   diagrams = callPackage ../development/python-modules/diagrams { };
 
   diceware = callPackage ../development/python-modules/diceware { };
