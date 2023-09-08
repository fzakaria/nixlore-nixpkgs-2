From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] wip
Date: Fri, 08 Sep 2023 14:24:17 +0000
Message-ID: <254047.patch.677f7cf90952@nixpkgs.nixlore.dev>
In-Reply-To: <254047@nixpkgs.nixlore.dev>
References: <254047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254047/commits/677f7cf90952bd23e7205c8db265d77e09d9c71d
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/frida/default.nix  |  2 +-
 .../frida/devkit-py-use-env-var-path.patch    | 16 ++++++++++----
 .../libraries/frida/lib-wrapper.nix           | 21 +++++++++++++++++--
 3 files changed, 32 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/frida/default.nix b/pkgs/development/libraries/frida/default.nix
index ace726a1a014..90a4b692384e 100644
--- a/pkgs/development/libraries/frida/default.nix
+++ b/pkgs/development/libraries/frida/default.nix
@@ -10,7 +10,7 @@ lib.makeScope pkgs.newScope (self: with self; {
 
   frida-gum-unwrapped = callPackage ./frida-gum { inherit (self) srcs; };
   wrapFridaLib = callPackage ./lib-wrapper.nix { inherit (self) srcs platforms; };
-  frida-gum = self.wrapFridaLib { unwrapped = self.frida-gum-unwrapped; devkitName = "frida-gum"; };
+  frida-gum = self.wrapFridaLib { unwrapped = self.frida-gum-unwrapped; devkitName = "frida-gum"; selfDerivation = self.frida-gum; };
 
   platforms = callPackage ./platforms.nix { };
 })
diff --git a/pkgs/development/libraries/frida/devkit-py-use-env-var-path.patch b/pkgs/development/libraries/frida/devkit-py-use-env-var-path.patch
index 9ecffc40f3ef..903891c54324 100644
--- a/pkgs/development/libraries/frida/devkit-py-use-env-var-path.patch
+++ b/pkgs/development/libraries/frida/devkit-py-use-env-var-path.patch
@@ -1,5 +1,5 @@
 diff --git a/releng/devkit.py b/releng/devkit.py
-index 45a422a..109d297 100755
+index 45a422a..4d06daf 100755
 --- a/releng/devkit.py
 +++ b/releng/devkit.py
 @@ -11,6 +11,7 @@ import shlex
@@ -14,16 +14,24 @@ index 45a422a..109d297 100755
  
  
  FRIDA_ROOT = Path(__file__).resolve().parent.parent
-+FRIDA_ROOT2 = Path(os.environ['FRIDA_LIB_ROOT'])
++FRIDA_ROOT2 = [Path(p) for p in os.environ.get('FRIDA_LIB_ROOTS', '').split(' ')]
  
  INCLUDE_PATTERN = re.compile("#include\s+[<\"](.*?)[>\"]")
  
-@@ -162,7 +164,7 @@ def generate_header(package, host, kit, flavor, meson_config, umbrella_header_pa
+@@ -74,6 +76,7 @@ def generate_devkit(kit, host, flavor, output_dir):
+     header_file = output_dir / f"{kit}.h"
+     if not umbrella_header_path.exists():
+         raise Exception(f"Header not found: {umbrella_header_path}")
++    umbrella_header_path = umbrella_header_path.resolve()
+     header_source = generate_header(package,
+                                     host,
+                                     kit,
+@@ -162,7 +165,7 @@ def generate_header(package, host, kit, flavor, meson_config, umbrella_header_pa
              check=True).stdout
          header_lines = header_dependencies.strip().split("\n")[1:]
          header_files = [Path(line.rstrip("\\").strip()) for line in header_lines]
 -        header_files = [h for h in header_files if h.is_relative_to(FRIDA_ROOT)]
-+        header_files = [h for h in header_files if h.is_relative_to(FRIDA_ROOT) or h.is_relative_to(FRIDA_ROOT2)]
++        header_files = [h for h in header_files if h.is_relative_to(FRIDA_ROOT) or any(h.is_relative_to(p) for p in FRIDA_ROOT2)]
  
      devkit_header_lines = []
      umbrella_header = header_files[0]
diff --git a/pkgs/development/libraries/frida/lib-wrapper.nix b/pkgs/development/libraries/frida/lib-wrapper.nix
index c31496c5ebb8..92c16cf28d2d 100644
--- a/pkgs/development/libraries/frida/lib-wrapper.nix
+++ b/pkgs/development/libraries/frida/lib-wrapper.nix
@@ -7,14 +7,16 @@
 , stdenv
 , python3
 , fetchFromGitHub
+, runCommandCC
 , pkg-config
 , pcre2
 , util-linuxMinimal
 , libselinux
 , libsepol
 , pcre
+, glib
 }:
-{ unwrapped, devkitName }:
+{ unwrapped, devkitName, selfDerivation }:
 # NOTE: this can change to a direct clone of the newly (2024-01-25, frida commit e53a678b) split out
 # releng module when that gets into a release.
 let
@@ -63,6 +65,8 @@ let
     cpp = 'c++'
     ar = 'ar'
     pkgconfig = 'pkg-config'
+    objcopy = 'objcopy'
+    nm = 'nm'
 
     [built-in options]
     c_args = []
@@ -100,7 +104,20 @@ stdenv.mkDerivation {
 
     python3 releng/devkit.py ${devkitName} ${fridaHost} $out
   '';
-  env.FRIDA_LIB_ROOT = unwrapped;
+
+  passthru.unwrapped = unwrapped;
+  passthru.tests = {
+    # verifies that the header can be included without external dependencies
+    includeHeader = runCommandCC "include-header-test" { } ''
+      echo '#include <${devkitName}.h>' > test.c
+      cc -c -isystem ${selfDerivation} test.c
+      touch $out
+    '';
+  };
+
+  # Include all includes within the unwrapped distribution and the build inputs
+  # of the unwrapped distribution (chiefly glib).
+  env.FRIDA_LIB_ROOTS = builtins.concatStringsSep " " [ unwrapped glib.out glib.dev ];
 
   meta = unwrapped.meta;
 }
