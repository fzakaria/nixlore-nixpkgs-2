From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.circus: reintroduce as python-modules
Date: Wed, 12 Jul 2023 09:56:26 +0000
Message-ID: <243040.patch.bd29b12fa29d@nixpkgs.nixlore.dev>
In-Reply-To: <243040@nixpkgs.nixlore.dev>
References: <243040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243040/commits/bd29b12fa29d73d6e2ab29c514ee5a2dc7f9b827
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/circus/default.nix         | 22 ++++++++++++++++
 pkgs/tools/networking/circus/default.nix      | 26 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 ++
 4 files changed, 25 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/python-modules/circus/default.nix
 delete mode 100644 pkgs/tools/networking/circus/default.nix

diff --git a/pkgs/development/python-modules/circus/default.nix b/pkgs/development/python-modules/circus/default.nix
new file mode 100644
index 000000000000..f2d0e486c27c
--- /dev/null
+++ b/pkgs/development/python-modules/circus/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildPythonPackage, fetchPypi, psutil, pyzmq, tornado }:
+
+buildPythonPackage rec {
+  pname = "circus";
+  version = "0.18.0";
+  format = "flit";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-GTzoIk4GjO1mckz0gxBvtmdLUaV1g6waDn7Xp+6Mcas=";
+  };
+
+  doCheck = false; # weird error
+
+  propagatedBuildInputs = [ psutil pyzmq tornado ];
+
+  meta = with lib; {
+    description = "A process and socket manager";
+    homepage = "https://github.com/circus-tent/circus";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/tools/networking/circus/default.nix b/pkgs/tools/networking/circus/default.nix
deleted file mode 100644
index 86ec0a95ac97..000000000000
--- a/pkgs/tools/networking/circus/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, python3, fetchPypi }:
-
-let
-  inherit (python3.pkgs) buildPythonApplication psutil pyzmq tornado;
-in
-
-buildPythonApplication rec {
-  pname = "circus";
-  version = "0.18.0";
-  format = "flit";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-GTzoIk4GjO1mckz0gxBvtmdLUaV1g6waDn7Xp+6Mcas=";
-  };
-
-  doCheck = false; # weird error
-
-  propagatedBuildInputs = [ psutil pyzmq tornado ];
-
-  meta = with lib; {
-    description = "A process and socket manager";
-    homepage = "https://github.com/circus-tent/circus";
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 862c6bca7e3e..8e603ae888d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6485,7 +6485,7 @@ with pkgs;
 
   circleci-cli = callPackage ../development/tools/misc/circleci-cli { };
 
-  circus = callPackage ../tools/networking/circus { };
+  circus = with python3Packages; toPythonApplication circus;
 
   cirrus-cli = callPackage ../development/tools/continuous-integration/cirrus-cli { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index db57e37fba1f..578081e4251a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1859,6 +1859,8 @@ self: super: with self; {
 
   circuitbreaker = callPackage ../development/python-modules/circuitbreaker { };
 
+  circus = callPackage ../development/python-modules/circus { };
+
   cirq = callPackage ../development/python-modules/cirq { };
 
   cirq-aqt = callPackage ../development/python-modules/cirq-aqt { };
