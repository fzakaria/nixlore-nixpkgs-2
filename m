From: "critbase" <12738442+critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gdtoolkit: init at 3.2.8
Date: Fri, 30 Jul 2021 21:56:15 +0000
Message-ID: <132174.patch.d9aff0adcd00@nixpkgs.nixlore.dev>
In-Reply-To: <132174@nixpkgs.nixlore.dev>
References: <132174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132174/commits/d9aff0adcd00a1cededd85b698c11a1460e0aa7e
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gdtoolkit/default.nix | 35 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/tools/gdtoolkit/default.nix

diff --git a/pkgs/development/tools/gdtoolkit/default.nix b/pkgs/development/tools/gdtoolkit/default.nix
new file mode 100644
index 000000000000..665dbe037b96
--- /dev/null
+++ b/pkgs/development/tools/gdtoolkit/default.nix
@@ -0,0 +1,35 @@
+{ lib, python3, fetchFromGitHub }:
+
+with python3.pkgs;
+
+let lark-parser080 = lark-parser.overrideAttrs (old: rec {
+      version = "0.8.0";
+      src = fetchFromGitHub {
+        owner = "lark-parser";
+        repo = "lark";
+        rev = version;
+        sha256 = "su7kToZ05OESwRCMPG6Z+XlFUvbEb3d8DgsTEcPJMg4=";
+      };
+    });
+
+in buildPythonApplication rec {
+  pname = "gdtoolkit";
+  version = "3.2.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "3+zr1JcCt8HPwDG0j+ttnzGOhvUmaz+qzbE2wGyT86M=";
+  };
+
+  propagatedBuildInputs = [ lark-parser080 docopt pyyaml setuptools ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/Scony/godot-gdscript-toolkit";
+    description = "Independent set of GDScript tools - parser, linter and formatter";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.critbase ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94b6a6444439..04835a6d19bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4626,6 +4626,8 @@ in
 
   gdmap = callPackage ../tools/system/gdmap { };
 
+  gdtoolkit = callPackage ../development/tools/gdtoolkit { };
+
   gelasio = callPackage ../data/fonts/gelasio { };
 
   gen-oath-safe = callPackage ../tools/security/gen-oath-safe { };
