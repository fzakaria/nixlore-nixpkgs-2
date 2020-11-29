From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.phx-class-registry: 2.1.2 -> 3.0.5 (name changed)
Date: Sun, 29 Nov 2020 18:48:41 +0000
Message-ID: <105390.patch.b7670b3b0888@nixpkgs.nixlore.dev>
In-Reply-To: <105390@nixpkgs.nixlore.dev>
References: <105390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105390/commits/b7670b3b088878709ff7a0ff3f3d69027c40ad9f
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream renamed the package class-registry into phx-class-registry.

Support for python2 has been dropped
---
 .../python-modules/class-registry/default.nix | 30 -----------------
 .../phx-class-registry/default.nix            | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 34 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/development/python-modules/class-registry/default.nix
 create mode 100644 pkgs/development/python-modules/phx-class-registry/default.nix

diff --git a/pkgs/development/python-modules/class-registry/default.nix b/pkgs/development/python-modules/class-registry/default.nix
deleted file mode 100644
index 9a3650bceb8b..000000000000
--- a/pkgs/development/python-modules/class-registry/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  buildPythonPackage,
-  fetchPypi,
-  lib,
-  nose,
-  six,
-}:
-
-buildPythonPackage rec {
-  pname = "class-registry";
-  version = "2.1.2";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0zjf9nczl1ifzj07bgs6mwxsfd5xck9l0lchv2j0fv2n481xp2v7";
-  };
-
-  propagatedBuildInputs = [ six ];
-  checkInputs = [ nose ];
-
-  # Tests currently failing.
-  doCheck = false;
-
-  meta = {
-    description = "Factory+Registry pattern for Python classes.";
-    homepage = "https://class-registry.readthedocs.io/en/latest/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kevincox ];
-  };
-}
diff --git a/pkgs/development/python-modules/phx-class-registry/default.nix b/pkgs/development/python-modules/phx-class-registry/default.nix
new file mode 100644
index 000000000000..fdb2016e33f7
--- /dev/null
+++ b/pkgs/development/python-modules/phx-class-registry/default.nix
@@ -0,0 +1,33 @@
+{ buildPythonPackage
+, isPy27
+, fetchPypi
+, lib
+, nose
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "phx-class-registry";
+  version = "3.0.5";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8RRirEEKjNo4wraoO1GiOQx9lSi671kctbVRsRq6KpI=";
+  };
+
+  propagatedBuildInputs = [ six ];
+  checkInputs = [ nose ];
+
+  # Tests currently failing.
+  doCheck = false;
+
+  pythonImportsCheck = [ "class_registry" ];
+
+  meta = with lib; {
+    description = "Factory+Registry pattern for Python classes.";
+    homepage = "https://class-registry.readthedocs.io/en/latest/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kevincox ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be068a6c5073..8d35752743bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1183,7 +1183,7 @@ in {
 
   ckcc-protocol = callPackage ../development/python-modules/ckcc-protocol { };
 
-  class-registry = callPackage ../development/python-modules/class-registry { };
+  phx-class-registry = callPackage ../development/python-modules/phx-class-registry { };
 
   cld2-cffi = callPackage ../development/python-modules/cld2-cffi { };
 
