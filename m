From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gpt4all: init at 1.0.8
Date: Sun, 20 Aug 2023 16:29:09 +0000
Message-ID: <250380.patch.a76c983a21a1@nixpkgs.nixlore.dev>
In-Reply-To: <250380@nixpkgs.nixlore.dev>
References: <250380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250380/commits/a76c983a21a11a5b394f2d3a959472095ca73919
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gpt4all/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/gpt4all/default.nix

diff --git a/pkgs/development/python-modules/gpt4all/default.nix b/pkgs/development/python-modules/gpt4all/default.nix
new file mode 100644
index 000000000000..aa4626265f28
--- /dev/null
+++ b/pkgs/development/python-modules/gpt4all/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, requests
+, tqdm
+}:
+
+buildPythonPackage rec {
+  pname = "gpt4all";
+  version = "1.0.8";
+  format = "wheel";
+
+  disabled = pythonOlder "3.8";
+
+  src = let
+    system = {
+      "x86_64-linux" = {
+        name = "x86_64";
+        hash = "sha256-lrX44Tl4TZzhGuosttOdeGaUPXy1dJF69I7KTMyzGhI=";
+      };
+    }.${stdenv.system} or (throw "Unsupported system");
+  in fetchPypi {
+    inherit pname format version;
+    inherit (system) hash;
+    platform = "manylinux1_${system.name}";
+    python = "py3";
+  };
+
+  nativeBuildInputs = [
+    requests
+    tqdm
+  ];
+
+  meta = with lib; {
+    description = "Python bindings for GPT4All";
+    homepage = "https://gpt4all.io";
+    license = licenses.zpl21;
+    maintainers = with maintainers; [ bbigras ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae5a5da09ff4..bbb6fe2648ee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4474,6 +4474,8 @@ self: super: with self; {
 
   gpustat = callPackage ../development/python-modules/gpustat { };
 
+  gpt4all = callPackage ../development/python-modules/gpt4all { };
+
   gpxpy = callPackage ../development/python-modules/gpxpy { };
 
   gpy = callPackage ../development/python-modules/gpy { };
