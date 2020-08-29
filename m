From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python2.pkgs.ujson: use compatible version
Date: Sat, 29 Aug 2020 11:22:06 +0000
Message-ID: <96598.patch.60396440d99a@nixpkgs.nixlore.dev>
In-Reply-To: <96598@nixpkgs.nixlore.dev>
References: <96598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96598/commits/60396440d99afd1fbd346aaf3207bea72650601a
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ujson/2.0.3.nix            | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 +++--
 2 files changed, 29 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/ujson/2.0.3.nix

diff --git a/pkgs/development/python-modules/ujson/2.0.3.nix b/pkgs/development/python-modules/ujson/2.0.3.nix
new file mode 100644
index 000000000000..2ab2d5ed39ef
--- /dev/null
+++ b/pkgs/development/python-modules/ujson/2.0.3.nix
@@ -0,0 +1,25 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, isPy3k
+, isPyPy
+, setuptools_scm
+}:
+
+buildPythonPackage rec {
+  pname = "ujson";
+  version = "2.0.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "18z9gb9ggy1r464b9q1gqs078mqgrkj6dys5a47529rqk3yfybdx";
+  };
+
+  nativeBuildInputs = [ setuptools_scm ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://pypi.python.org/pypi/ujson";
+    description = "Ultra fast JSON encoder and decoder for Python";
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3e43854afd20..b0e279b6cd86 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6993,7 +6993,9 @@ in {
 
   carbon = callPackage ../development/python-modules/carbon { };
 
-  ujson = callPackage ../development/python-modules/ujson { };
+  ujson = if isPy27
+    then callPackage ../development/python-modules/ujson/2.0.3.nix { }
+    else callPackage ../development/python-modules/ujson { };
 
   unidecode = callPackage ../development/python-modules/unidecode {};
 
@@ -7853,7 +7855,7 @@ in {
   rxv     = callPackage ../development/python-modules/rxv     { };
 
   userpath = callPackage ../development/python-modules/userpath { };
-  
+
   pooch = callPackage ../development/python-modules/pooch {};
 
 });
