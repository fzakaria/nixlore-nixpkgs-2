From: "Alex Hamilton" <1622250+Aehmlo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.umi_tools: init at 1.1.2
Date: Wed, 26 Oct 2022 15:02:00 +0000
Message-ID: <197920.patch.0de0359de52b@nixpkgs.nixlore.dev>
In-Reply-To: <197920@nixpkgs.nixlore.dev>
References: <197920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197920/commits/0de0359de52bf8d592409927529abeb56e2387cd
X-GitHub-Login: Aehmlo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/umi_tools/default.nix      | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/umi_tools/default.nix

diff --git a/pkgs/development/python-modules/umi_tools/default.nix b/pkgs/development/python-modules/umi_tools/default.nix
new file mode 100644
index 000000000000..470d77dad666
--- /dev/null
+++ b/pkgs/development/python-modules/umi_tools/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, gcc
+, zlib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, numpy
+, pandas
+, pysam
+, future
+, six
+, regex
+, scipy
+, matplotlib
+, pybktree
+}:
+
+buildPythonPackage rec {
+  pname = "umi_tools";
+  version = "1.1.2";
+
+  format = "setuptools";
+  disabled = pythonOlder "3.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "tar.gz";
+    hash = "sha256-BEYPDjD8ftIn/hrVESbNHL3bFQLUeWzpjXrGHyUJ1B8=";
+  };
+
+  nativeBuildInputs = [ gcc zlib ];
+  propagatedBuildInputs = [
+    numpy
+    pandas
+    pysam
+    future
+    six
+    regex
+    scipy
+    matplotlib
+    pybktree
+  ];
+
+  meta = with lib; {
+    description = "Tools for dealing with unique molecular identifiers";
+    homepage = "https://umi-tools.readthedocs.io/en/latest/";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ aehmlo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a4e83a37c8c2..d38962117936 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13451,6 +13451,10 @@ self: super: with self; {
 
   umodbus = callPackage ../development/python-modules/umodbus { };
 
+  umi_tools = callPackage ../development/python-modules/umi_tools {
+    inherit (self) numpy pandas pysam future six regex scipy matplotlib pybktree;
+  };
+
   u-msgpack-python = callPackage ../development/python-modules/u-msgpack-python { };
 
   unasync = callPackage ../development/python-modules/unasync { };
