From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python3Packages.macholib: init at 1.14
Date: Mon, 05 Jul 2021 17:06:19 +0000
Message-ID: <129344.patch.a2d8a8aabf62@nixpkgs.nixlore.dev>
In-Reply-To: <129344@nixpkgs.nixlore.dev>
References: <129344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129344/commits/a2d8a8aabf62d2a82f539a96ac23a9fc2291a204
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/macholib/default.nix       | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/macholib/default.nix

diff --git a/pkgs/development/python-modules/macholib/default.nix b/pkgs/development/python-modules/macholib/default.nix
new file mode 100644
index 000000000000..45a24483ba72
--- /dev/null
+++ b/pkgs/development/python-modules/macholib/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchPypi, python3Packages }:
+
+python3Packages.buildPythonPackage rec {
+  pname = "macholib";
+  version = "1.14";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-DENryEfnsdm9oFYDUb9218r5MPtYWoKNE2CIOe9CxDI=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ altgraph ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Mach-O header analysis and editing";
+    homepage = "https://github.com/ronaldoussoren/macholib";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kranzes ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4b50c1b4d51..6938db7d0518 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4245,6 +4245,8 @@ in {
     inherit (pkgs.darwin.apple_sdk.frameworks) CoreFoundation CoreServices;
   };
 
+  macholib = callPackage ../development/python-modules/macholib { };
+
   macropy = callPackage ../development/python-modules/macropy { };
 
   maestral = callPackage ../development/python-modules/maestral { };
