From: =?utf-8?q?Vojt=C4=9Bch_K=C3=A1n=C4=9B?= <vojtech.kane@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] pythonPackages.hsluv: init at 5.0.2
Date: Fri, 05 Mar 2021 13:59:06 +0000
Message-ID: <115189.patch.3b8ff6e8558c@nixpkgs.nixlore.dev>
In-Reply-To: <115189@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189/commits/3b8ff6e8558c974e40b4cc001cf165995571c29b
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hsluv/default.nix          | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/hsluv/default.nix

diff --git a/pkgs/development/python-modules/hsluv/default.nix b/pkgs/development/python-modules/hsluv/default.nix
new file mode 100644
index 000000000000..63ac4cb623bc
--- /dev/null
+++ b/pkgs/development/python-modules/hsluv/default.nix
@@ -0,0 +1,20 @@
+{ lib, fetchPypi, buildPythonPackage, }:
+
+buildPythonPackage rec {
+  pname = "hsluv";
+  version = "5.0.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-/+qYspxqfSWkKW7tQAtJHIn9iTZYBqD2Ru3kTAQ3J/o=";
+  };
+
+  pythonImportsCheck = [ "hsluv" ];
+
+  meta = with lib; {
+    description = "A Python implementation of HSLuv (revision 4)";
+    homepage = "https://www.hsluv.org";
+    license = licenses.mit;
+    maintainers = with maintainers; [ vojta001 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8a44c1dbbb8d..2f43b34d2c61 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3020,6 +3020,8 @@ in {
 
   hsaudiotag = callPackage ../development/python-modules/hsaudiotag { };
 
+  hsluv = callPackage ../development/python-modules/hsluv { };
+
   hstspreload = callPackage ../development/python-modules/hstspreload { };
 
   html2text = if isPy3k then
