From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] testing
Date: Tue, 04 Oct 2022 12:34:15 +0000
Message-ID: <194412.patch.fac8a0a52148@nixpkgs.nixlore.dev>
In-Reply-To: <194412@nixpkgs.nixlore.dev>
References: <194412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194412/commits/fac8a0a521481f81c1c9dd81b32f135c16148b13
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/mkosi/default.nix   | 27 ++++++++++++++-----
 .../mkosi/fix_detect_distribution.patch       | 12 +++++++++
 2 files changed, 33 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/tools/virtualization/mkosi/fix_detect_distribution.patch

diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
index 6bde0f953771..dcca2dec6b6c 100644
--- a/pkgs/tools/virtualization/mkosi/default.nix
+++ b/pkgs/tools/virtualization/mkosi/default.nix
@@ -1,6 +1,8 @@
 { lib
 , fetchFromGitHub
 , python3
+, stdenv
+, glibc
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -8,17 +10,30 @@ python3.pkgs.buildPythonApplication rec {
   version = "13";
   format = "setuptools";
 
-  src = fetchFromGitHub {
-    owner = "systemd";
-    repo = "mkosi";
-    rev = "v${version}";
-    hash = "sha256-4eBxxCPpMcbnTtGpYw0FuxdNZ7sxSbaaavoJZ6Kboa0=";
-  };
+  #src = fetchFromGitHub {
+  #  owner = "systemd";
+  #  repo = "mkosi";
+  #  rev = "v${version}";
+  #  hash = "sha256-4eBxxCPpMcbnTtGpYw0FuxdNZ7sxSbaaavoJZ6Kboa0=";
+  #};
+  src = /home/onny/projects/mkosi;
+  unpackPhase = ''cp -r --no-preserve=mode $src/* .'';
 
   propagatedBuildInputs = with python3.pkgs; [
     pexpect
   ];
 
+  postInstall = ''
+    wrapProgram $out/bin/mkosi \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
+      --prefix LD_LIBRARY_PATH :"${lib.makeLibraryPath [ stdenv.cc.libc.out glibc.out ]}"
+  '';
+
+  disabledTests = [
+    "test_os_distribution"
+    "test_centos_brtfs"
+  ];
+
   checkInputs = with python3.pkgs; [
     pytestCheckHook
   ];
diff --git a/pkgs/tools/virtualization/mkosi/fix_detect_distribution.patch b/pkgs/tools/virtualization/mkosi/fix_detect_distribution.patch
new file mode 100644
index 000000000000..f8e4c932dbaf
--- /dev/null
+++ b/pkgs/tools/virtualization/mkosi/fix_detect_distribution.patch
@@ -0,0 +1,12 @@
+diff --git a/mkosi/__init__.py b/mkosi/__init__.py
+index a816a74..f4f64f5 100644
+--- a/mkosi/__init__.py
++++ b/mkosi/__init__.py
+@@ -5805,6 +5805,7 @@ def load_distribution(args: argparse.Namespace) -> argparse.Namespace:
+         if args.distribution is None:
+             args.distribution = d
+ 
++    args.distribution = "debian"
+     if args.distribution is None:
+         die("Couldn't detect distribution.")
+ 
