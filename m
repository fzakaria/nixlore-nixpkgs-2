From: "Payas Relekar" <relekarpayas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gdtoolkit: init at 3.2.7
Date: Thu, 05 Aug 2021 15:24:00 +0000
Message-ID: <132796.patch.8264612b7470@nixpkgs.nixlore.dev>
In-Reply-To: <132796@nixpkgs.nixlore.dev>
References: <132796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132796/commits/8264612b747038c97ae56147efd2d669aafa1043
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gdtoolkit/default.nix      | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/gdtoolkit/default.nix

diff --git a/pkgs/development/python-modules/gdtoolkit/default.nix b/pkgs/development/python-modules/gdtoolkit/default.nix
new file mode 100644
index 000000000000..4e643d88508f
--- /dev/null
+++ b/pkgs/development/python-modules/gdtoolkit/default.nix
@@ -0,0 +1,39 @@
+{ lib, buildPythonApplication, fetchPypi, fetchFromGitHub, python }:
+
+let
+  py = python.override {
+    packageOverrides = self: super: {
+      lark-parser = super.lark-parser.overridePythonAttrs (oldAttrs: rec {
+        version = "0.8.0";
+        src = fetchFromGitHub {
+          owner = "lark-parser";
+          repo = "lark";
+          rev = version;
+          sha256 = "sha256-su7kToZ05OESwRCMPG6Z+XlFUvbEb3d8DgsTEcPJMg4=";
+        };
+      });
+    };
+  };
+in with py.pkgs;
+buildPythonApplication rec {
+  pname = "gdtoolkit";
+  version = "3.2.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-Y3NlBKKmHeL96dbHsaaIjHkLfc4L5k6seMSHEkN24+A=";
+  };
+
+  propagatedBuildInputs = [ docopt pyyaml lark-parser ];
+
+  checkInputs = [ js2py ];
+  dontUseSetuptoolsCheck = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/Scony/godot-gdscript-toolkit";
+    description =
+      "Independent set of GDScript tools - parser, linter and formatter";
+    license = licenses.mit;
+    maintainers = [ payas ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad08cb107d56..dadd4df4ff89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5483,6 +5483,8 @@ in
 
   godot-server = callPackage ../development/tools/godot/server.nix { };
 
+  gdtoolkit = python3Packages.callPackage ../development/python-modules/gdtoolkit/default.nix {};
+
   goklp = callPackage ../tools/networking/goklp {};
 
   go-mtpfs = callPackage ../tools/filesystems/go-mtpfs { };
