From: "Xavier Detant" <1016863+FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/26] pythonPackages.humanhash3 : init at version 0.0.6
Date: Tue, 21 Feb 2023 17:55:00 +0000
Message-ID: <217532.patch.750d1ed2b19a@nixpkgs.nixlore.dev>
In-Reply-To: <217532@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532/commits/750d1ed2b19aade0f9913b7b056f1c7e45796d6a
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/humanhash3/default.nix     | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/humanhash3/default.nix

diff --git a/pkgs/development/python-modules/humanhash3/default.nix b/pkgs/development/python-modules/humanhash3/default.nix
new file mode 100644
index 000000000000..cf855f8ab364
--- /dev/null
+++ b/pkgs/development/python-modules/humanhash3/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, fetchPypi
+, python
+, buildPythonPackage
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "humanhash3";
+  version = "0.0.6";
+  format = "setuptools";
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "tar.gz";
+    hash = "sha256-ia4V9gNL2wflOsKy4kbMcTGUB2bSsrcLc5jdJ8ZAsas=";
+  };
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "humanhash" ];
+
+  meta = with lib; {
+    description = "Provides human-readable representations of digests";
+    homepage = "https://github.com/blag/humanhash";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ FaustXVI ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9caa0220e7a5..aecf5901f07f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5324,6 +5324,8 @@ self: super: with self; {
 
   human-readable = callPackage ../development/python-modules/human-readable { };
 
+  humanhash3 = callPackage ../development/python-modules/humanhash3 { };
+
   humblewx = callPackage ../development/python-modules/humblewx { };
 
   hupper = callPackage ../development/python-modules/hupper { };
