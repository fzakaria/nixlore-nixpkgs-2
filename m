From: "Alex Hamilton" <1622250+Aehmlo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.pybktree: init at 1.1
Date: Wed, 26 Oct 2022 15:01:59 +0000
Message-ID: <197920.patch.479d26de34d1@nixpkgs.nixlore.dev>
In-Reply-To: <197920@nixpkgs.nixlore.dev>
References: <197920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197920/commits/479d26de34d161d362efd0dacd76da60d18a7f0c
X-GitHub-Login: Aehmlo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybktree/default.nix       | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybktree/default.nix

diff --git a/pkgs/development/python-modules/pybktree/default.nix b/pkgs/development/python-modules/pybktree/default.nix
new file mode 100644
index 000000000000..c9fcda459b31
--- /dev/null
+++ b/pkgs/development/python-modules/pybktree/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "pybktree";
+  version = "1.1";
+
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "tar.gz";
+    hash = "sha256-7sADfN09dVPm1yQ1pDeb7eZL4XxnEvFJ5IUWljgVTSs=";
+  };
+
+  meta = with lib; {
+    description = "Generic, pure python implementation of a BK-tree data structure";
+    homepage = "https://github.com/Jetsetter/pybktree";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ aehmlo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f44a7c9012a4..a4e83a37c8c2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8905,6 +8905,8 @@ self: super: with self; {
 
   pybindgen = callPackage ../development/python-modules/pybindgen { };
 
+  pybktree = callPackage ../development/python-modules/pybktree { };
+
   pyblackbird = callPackage ../development/python-modules/pyblackbird { };
 
   pybluez = callPackage ../development/python-modules/pybluez {
