From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.beancount-docverif: rename from beancount_docverif
Date: Sun, 08 Oct 2023 03:16:30 +0000
Message-ID: <259679.patch.70a357a075e1@nixpkgs.nixlore.dev>
In-Reply-To: <259679@nixpkgs.nixlore.dev>
References: <259679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259679/commits/70a357a075e1683081ae42898f25455b05c1c4cc
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../beancount-docverif/default.nix            | 52 +++++++++++++++++++
 .../beancount_docverif/default.nix            | 51 ------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 54 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/development/python-modules/beancount-docverif/default.nix
 delete mode 100644 pkgs/development/python-modules/beancount_docverif/default.nix

diff --git a/pkgs/development/python-modules/beancount-docverif/default.nix b/pkgs/development/python-modules/beancount-docverif/default.nix
new file mode 100644
index 000000000000..34c0460baed8
--- /dev/null
+++ b/pkgs/development/python-modules/beancount-docverif/default.nix
@@ -0,0 +1,52 @@
+{ lib, buildPythonPackage, fetchPypi, isPy3k
+, setuptools-scm
+, beancount
+, pytest, sh
+}:
+
+buildPythonPackage rec {
+  version = "1.0.1";
+  pname = "beancount-docverif";
+
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    pname = "beancount_docverif";
+    inherit version;
+    hash = "sha256-CFBv1FZP5JO+1MPnD86ttrO42zZlvE157zqig7s4HOg=";
+  };
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    beancount
+  ];
+
+  nativeCheckInputs = [
+    pytest
+    sh
+  ];
+
+  checkPhase = ''
+    pytest
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/siriobalmelli/beancount_docverif";
+    description = "Document verification plugin for Beancount";
+    longDescription = ''
+        Docverif is the "Document Verification" plugin for beancount, fulfilling the following functions:
+
+        - Require that every transaction touching an account have an accompanying document on disk.
+        - Explicitly declare the name of a document accompanying a transaction.
+        - Explicitly declare that a transaction is expected not to have an accompanying document.
+        - Look for an "implicit" PDF document matching transaction data.
+        - Associate (and require) a document with any type of entry, including open entries themselves.
+        - Guarantee integrity: verify that every document declared does in fact exist on disk.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ siriobalmelli ];
+  };
+}
diff --git a/pkgs/development/python-modules/beancount_docverif/default.nix b/pkgs/development/python-modules/beancount_docverif/default.nix
deleted file mode 100644
index 521652f8424d..000000000000
--- a/pkgs/development/python-modules/beancount_docverif/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, isPy3k
-, setuptools-scm
-, beancount
-, pytest, sh
-}:
-
-buildPythonPackage rec {
-  version = "1.0.1";
-  pname = "beancount_docverif";
-
-  disabled = !isPy3k;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-CFBv1FZP5JO+1MPnD86ttrO42zZlvE157zqig7s4HOg=";
-  };
-
-  nativeBuildInputs = [
-    setuptools-scm
-  ];
-
-  propagatedBuildInputs = [
-    beancount
-  ];
-
-  nativeCheckInputs = [
-    pytest
-    sh
-  ];
-
-  checkPhase = ''
-    pytest
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/siriobalmelli/beancount_docverif";
-    description = "Document verification plugin for Beancount";
-    longDescription = ''
-        Docverif is the "Document Verification" plugin for beancount, fulfilling the following functions:
-
-        - Require that every transaction touching an account have an accompanying document on disk.
-        - Explicitly declare the name of a document accompanying a transaction.
-        - Explicitly declare that a transaction is expected not to have an accompanying document.
-        - Look for an "implicit" PDF document matching transaction data.
-        - Associate (and require) a document with any type of entry, including open entries themselves.
-        - Guarantee integrity: verify that every document declared does in fact exist on disk.
-    '';
-    license = licenses.mit;
-    maintainers = with maintainers; [ siriobalmelli ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 74e3d05a3bb2..56f2244818fb 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -56,6 +56,7 @@ mapAliases ({
   backports_tempfile = throw "backports_tempfile has been removed, since we no longer need to backport to python3.3"; # added 2023-07-28
   backports_unittest-mock = throw "backports_unittest-mock has been removed, since we no longer need to backport to python3.2"; # added 2023-07-28
   backports_weakref = throw "backports_weakref has been removed, since we no longer need to backport to python3.3"; # added 2023-07-28
+  beancount_docverif = beancount-docverif; # added 2023-10-08
   bedup = throw "bedup was removed because it was broken and abandoned upstream"; # added 2023-02-04
   bitcoin-price-api = throw "bitcoin-price-api has been removed, it was using setuptools 2to3 translation feautre, which has been removed in setuptools 58"; # added 2022-02-15
   BlinkStick = blinkstick; # added 2023-02-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8768daa8771e..a1dd74510a35 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1364,7 +1364,7 @@ self: super: with self; {
 
   beancount-parser = callPackage ../development/python-modules/beancount-parser { };
 
-  beancount_docverif = callPackage ../development/python-modules/beancount_docverif { };
+  beancount-docverif = callPackage ../development/python-modules/beancount-docverif { };
 
   beanstalkc = callPackage ../development/python-modules/beanstalkc { };
 
