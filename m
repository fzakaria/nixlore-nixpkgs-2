From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] j2cli: add builders
Date: Sun, 02 Oct 2022 21:07:07 +0000
Message-ID: <194121.patch.0f45a4c5bb9b@nixpkgs.nixlore.dev>
In-Reply-To: <194121@nixpkgs.nixlore.dev>
References: <194121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194121/commits/0f45a4c5bb9b4c74efb2ae5594384acf64b30653
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/j2cli/default.nix          |  5 +-
 .../python-modules/j2cli/generators.nix       | 73 +++++++++++++++++++
 2 files changed, 77 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/j2cli/generators.nix

diff --git a/pkgs/development/python-modules/j2cli/default.nix b/pkgs/development/python-modules/j2cli/default.nix
index c83b1c77e2cc..ddd3113670b4 100644
--- a/pkgs/development/python-modules/j2cli/default.nix
+++ b/pkgs/development/python-modules/j2cli/default.nix
@@ -1,4 +1,5 @@
 { lib
+, pkgs
 , buildPythonPackage
 , fetchPypi
 , jinja2
@@ -18,6 +19,8 @@ buildPythonPackage rec {
   doCheck = false; # tests aren't installed thus aren't found, so skip
   propagatedBuildInputs = [ jinja2 pyyaml setuptools ];
 
+  passthru = import ./generators.nix { inherit lib pkgs; };
+
   meta = with lib; {
     homepage = "https://github.com/kolypto/j2cli";
     description = "Jinja2 Command-Line Tool";
@@ -26,7 +29,7 @@ buildPythonPackage rec {
       J2Cli is a command-line tool for templating in shell-scripts,
       leveraging the Jinja2 library.
     '';
-    maintainers = with maintainers; [ rushmorem SuperSandro2000 ];
+    maintainers = with maintainers; [ rushmorem SuperSandro2000 pbsds ];
   };
 
 }
diff --git a/pkgs/development/python-modules/j2cli/generators.nix b/pkgs/development/python-modules/j2cli/generators.nix
new file mode 100644
index 000000000000..47ea0eb32b38
--- /dev/null
+++ b/pkgs/development/python-modules/j2cli/generators.nix
@@ -0,0 +1,73 @@
+{ lib
+, pkgs
+}:
+
+rec {
+
+  # A selection of j2cli-based builders.
+  # These builders largely follow the format of pkgs.writeText{,File,Dir}
+
+  generateFile =
+    args_@{ name # derivation name
+          , data # j2cli data
+          , template  # j2cli template
+          , destination ? "" # $out suffix
+          , executable ? false # whether result is marked executable
+          , ...
+          }:
+    let
+      args = builtins.removeAttrs args_ [ "name" "data" "template" "destination" "executable" ];
+
+      dataFile = (pkgs.formats.json { }).generate "${name}-data.json" data;
+
+      templateFile = pkgs.writeText "${name}-template.j2" template;
+
+      dest = lib.escapeShellArg "${destination}";
+
+    in pkgs.runCommand name args ''
+      ${lib.optionalString (destination != "") ''
+        mkdir -p "$( dirname "$out"${dest} )"
+      ''}
+
+      ${pkgs.j2cli}/bin/j2 ${templateFile} ${dataFile} -f json -o "$out"${destination}
+
+      ${lib.optionalString executable ''
+        chmod +x "$out"${destination}
+      ''}
+    '';
+
+
+  # simpler version
+
+  generate = name: data: template:
+    generateFile { inherit name data template; };
+
+
+  # simple version inside a directory
+
+  generateDir = name: data: template:
+    generateFile {
+      inherit name data template;
+      destination = "/${name}";
+    };
+
+
+  # executable version
+
+  generateScript = name: data: template:
+    generateFile {
+      inherit name data template;
+      executable = true;
+    };
+
+
+  # executable version inside /bin
+
+  generateScriptBin = name: data: template:
+    generateFile {
+      inherit name data template;
+      executable = true;
+      destination = "/bin/${name}";
+    };
+
+}
