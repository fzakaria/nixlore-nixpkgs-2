From: "Pooya Moradi" <pvonmoradi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/25] rshell: move the directory to pkgs/development/embedded/
Date: Thu, 12 Aug 2021 19:02:38 +0000
Message-ID: <133653.patch.7bb75b3c41a0@nixpkgs.nixlore.dev>
In-Reply-To: <133653@nixpkgs.nixlore.dev>
References: <133653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133653/commits/7bb75b3c41a0f82de80641fb033eae57c7e36622
X-GitHub-Login: pvonmoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/rshell/default.nix | 20 ++++++++++++++++++++
 pkgs/development/tools/rshell/default.nix    | 20 --------------------
 pkgs/top-level/all-packages.nix              |  2 +-
 3 files changed, 21 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/development/embedded/rshell/default.nix
 delete mode 100644 pkgs/development/tools/rshell/default.nix

diff --git a/pkgs/development/embedded/rshell/default.nix b/pkgs/development/embedded/rshell/default.nix
new file mode 100644
index 000000000000..bcda3c02dd63
--- /dev/null
+++ b/pkgs/development/embedded/rshell/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonApplication, fetchPypi, pyserial, pyudev }:
+
+buildPythonApplication rec {
+  pname = "rshell";
+  version = "0.0.30";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "d2002d40d735204037d6142a6c2d51beecc763c124faaf759cabf7acd945be95";
+  };
+
+  propagatedBuildInputs = [ pyserial pyudev ];
+
+  meta = with lib; {
+    homepage = "https://github.com/dhylands/rshell";
+    description = "Remote Shell for MicroPython";
+    license = licenses.mit;
+    maintainers = with maintainers; [ c0deaddict ];
+  };
+}
diff --git a/pkgs/development/tools/rshell/default.nix b/pkgs/development/tools/rshell/default.nix
deleted file mode 100644
index bcda3c02dd63..000000000000
--- a/pkgs/development/tools/rshell/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ lib, buildPythonApplication, fetchPypi, pyserial, pyudev }:
-
-buildPythonApplication rec {
-  pname = "rshell";
-  version = "0.0.30";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "d2002d40d735204037d6142a6c2d51beecc763c124faaf759cabf7acd945be95";
-  };
-
-  propagatedBuildInputs = [ pyserial pyudev ];
-
-  meta = with lib; {
-    homepage = "https://github.com/dhylands/rshell";
-    description = "Remote Shell for MicroPython";
-    license = licenses.mit;
-    maintainers = with maintainers; [ c0deaddict ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa02513a1807..983c8f8ae7d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18474,7 +18474,7 @@ with pkgs;
 
   ronn = callPackage ../development/tools/ronn { };
 
-  rshell = python3.pkgs.callPackage ../development/tools/rshell { };
+  rshell = python3.pkgs.callPackage ../development/embedded/rshell { };
 
   rttr = callPackage ../development/libraries/rttr { };
 
