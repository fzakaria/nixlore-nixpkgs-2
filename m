From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lief: 0.12.1 -> 0.12.2
Date: Mon, 19 Sep 2022 00:53:15 +0000
Message-ID: <191863.patch.c5687d73a9f4@nixpkgs.nixlore.dev>
In-Reply-To: <191863@nixpkgs.nixlore.dev>
References: <191863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191863/commits/c5687d73a9f4ba44cf3f3f26a63530dc2a96ffb2
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/lief/default.nix    |  8 ++++++--
 .../setup-py-complete-copy2-transition.patch   | 18 ++++++++++++++++++
 2 files changed, 24 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/lief/setup-py-complete-copy2-transition.patch

diff --git a/pkgs/development/libraries/lief/default.nix b/pkgs/development/libraries/lief/default.nix
index 1b538c880a12..f06c8e0e8997 100644
--- a/pkgs/development/libraries/lief/default.nix
+++ b/pkgs/development/libraries/lief/default.nix
@@ -10,15 +10,19 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "lief";
-  version = "0.12.1";
+  version = "0.12.2";
 
   src = fetchFromGitHub {
     owner = "lief-project";
     repo = "LIEF";
     rev = version;
-    sha256 = "sha256-IQqPwTNFHLOr8iwg8IhXpuiyg2rIdFuVDzwT39eA6/c=";
+    sha256 = "sha256-/ndScq6qfQt68bWtRs/RTQjLykbjnTu1K56Rlc35WjI=";
   };
 
+  patches = [
+    ./setup-py-complete-copy2-transition.patch
+  ];
+
   outputs = [ "out" "py" ];
 
   nativeBuildInputs = [
diff --git a/pkgs/development/libraries/lief/setup-py-complete-copy2-transition.patch b/pkgs/development/libraries/lief/setup-py-complete-copy2-transition.patch
new file mode 100644
index 000000000000..110a5ca3607a
--- /dev/null
+++ b/pkgs/development/libraries/lief/setup-py-complete-copy2-transition.patch
@@ -0,0 +1,18 @@
+See https://github.com/lief-project/LIEF/issues/770#issuecomment-1250394972
+
+diff --git a/setup.py b/setup.py
+index 7af3e203..d276cc23 100644
+--- a/setup.py
++++ b/setup.py
+@@ -346,9 +346,8 @@ class BuildLibrary(build_ext):
+             sdk_path = str(sdk_path.pop())
+             sdk_output = str(pathlib.Path(CURRENT_DIR) / "build")
+ 
+-            copy_file(
+-                sdk_path, sdk_output, verbose=self.verbose,
+-                dry_run=self.dry_run)
++            if not self.dry_run:
++                copy2(sdk_path, sdk_output)
+ 
+ def get_platform():
+     out = get_platform_backup()
