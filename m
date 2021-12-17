From: "travisdavis-ops" <travisdavismedia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.xxh: init as 0.8.7
Date: Fri, 17 Dec 2021 18:38:44 +0000
Message-ID: <151112.patch.c68aa0e962c8@nixpkgs.nixlore.dev>
In-Reply-To: <151112@nixpkgs.nixlore.dev>
References: <151112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151112/commits/c68aa0e962c8af3a73b8a6f315ebafc0b6fc6e52
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/xxh/default.nix        | 23 +++++++++++++++++++++++
 pkgs/top-level/python-packages.nix |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/shells/xxh/default.nix

diff --git a/pkgs/shells/xxh/default.nix b/pkgs/shells/xxh/default.nix
new file mode 100644
index 000000000000..e6bca04c815c
--- /dev/null
+++ b/pkgs/shells/xxh/default.nix
@@ -0,0 +1,23 @@
+{ lib, python3Packages, buildPythonApplication, fetchPypi}:
+
+buildPythonApplication rec {
+  pname = "xxh-xxh";
+  version = "0.8.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-NggUTiA1t9Oookhzs9106htEYIkpceJlUG/UYnStKXM=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    pexpect
+    pyyaml
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/xxh/xxh";
+    description = "Tool to use your shell with remote SSH connections";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ travisdavis-ops ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b56c7119a310..bf06bbe76f02 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10339,6 +10339,8 @@ in {
     inherit (pkgs.xorg) xorgserver;
   };
 
+  xxh = callPackage ../shells/xxh {};
+
   xxhash = callPackage ../development/python-modules/xxhash { };
 
   yahooweather = callPackage ../development/python-modules/yahooweather { };
