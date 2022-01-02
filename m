From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cmapy: init at 0.6.6
Date: Sun, 02 Jan 2022 20:38:24 +0000
Message-ID: <153255.patch.a5c033507c5f@nixpkgs.nixlore.dev>
In-Reply-To: <153255@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255/commits/a5c033507c5ffbc7fab5685e197f55d085869181
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cmapy/default.nix          | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/cmapy/default.nix

diff --git a/pkgs/development/python-modules/cmapy/default.nix b/pkgs/development/python-modules/cmapy/default.nix
new file mode 100644
index 000000000000..bd9c064754e4
--- /dev/null
+++ b/pkgs/development/python-modules/cmapy/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildPythonPackage, fetchPypi, matplotlib, opencv4, numpy }:
+
+buildPythonPackage rec{
+  pname = "cmapy";
+  version = "0.6.6";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-y1KmswV8SaFG+wlkuDAvL7fWHf5q5t4amLY2qs6AUlU=";
+  };
+
+  propagatedBuildInputs = [ matplotlib opencv4 numpy ];
+  postPatch = ''
+    sed -i 's/opencv-python/opencv/' setup.py
+  '';
+
+  meta = with lib;{
+    homepage = "https://gitlab.com/cvejarano-oss/cmapy";
+    license = licenses.mit;
+    description = "Use Matplotlib colormaps with OpenCV in Python";
+    mantainers = with mantainers;[ pasqui023 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7df2d7214704..4d386055d3ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2300,6 +2300,8 @@ self: super: with self; {
 
   clvm-tools-rs = throw "clvm-tools-rs has been removed. see https://github.com/NixOS/nixpkgs/pull/270254";
 
+  cmapy = callPackage ../development/python-modules/cmapy { };
+
   cma = callPackage ../development/python-modules/cma { };
 
   cmaes = callPackage ../development/python-modules/cmaes { };
