From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] python3Packages.petact: init at 0.1.2
Date: Thu, 24 Feb 2022 00:29:32 +0000
Message-ID: <161596.patch.c5d13216f09a@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/c5d13216f09ae1c067307bbc247a0ee33dd45262
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/petact/default.nix         | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/petact/default.nix

diff --git a/pkgs/development/python-modules/petact/default.nix b/pkgs/development/python-modules/petact/default.nix
new file mode 100644
index 000000000000..7cbf1f52763e
--- /dev/null
+++ b/pkgs/development/python-modules/petact/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+let
+  pname = "petact";
+  version = "0.1.2";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-XcsNRPhqYB5Bot75dwmTzQ6kXHbTfrPzXj3WGqUDUOY=";
+  };
+
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "petact"
+  ];
+
+  meta = with lib; {
+    description = "A package extraction tool";
+    homepage = "https://github.com/matthewscholefield/petact";
+    license = licenses.mit;
+    maintainers = teams.mycroft.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 780e9b766474..1b70c5a020c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6167,6 +6167,8 @@ in {
 
   pescea = callPackage ../development/python-modules/pescea { };
 
+  petact = callPackage ../development/python-modules/petact { };
+
   pex = callPackage ../development/python-modules/pex { };
 
   pexif = callPackage ../development/python-modules/pexif { };
