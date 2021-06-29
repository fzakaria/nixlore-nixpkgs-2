From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.ansible-core: fix ansible-galaxy
Date: Tue, 29 Jun 2021 15:11:02 +0000
Message-ID: <128636.patch.df36c9e43630@nixpkgs.nixlore.dev>
In-Reply-To: <128636@nixpkgs.nixlore.dev>
References: <128636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128636/commits/df36c9e4363081957cca8a2adc7b4a5ccd35c242
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ansible/core.nix           | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 4dd606c9adbf..b91cc8269abe 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -2,6 +2,7 @@
 , callPackage
 , buildPythonPackage
 , fetchPypi
+, fetchFromGitHub
 , installShellFiles
 , cryptography
 , jinja2
@@ -22,10 +23,24 @@
 }:
 
 let
+
   ansible-collections = callPackage ./collections.nix {
     version = "4.1.0";
     sha256 = "0rrivq1g0vizah8zmf012lzig2xxfk5x1371k16s3nn4zfkwqqgm";
   };
+
+  # resolvelib 0.x minor versions are breaking.
+  # Ansible specifically needs this version for ansible-galaxy to work.
+  resolvelib-0_5 = resolvelib.overrideAttrs (old: rec {
+    version = "0.5.4";
+    src = fetchFromGitHub {
+      owner = "sarugaku";
+      repo = "resolvelib";
+      rev = version;
+      sha256 = "0697y330sqhiclk25v151qxg7aixzpj434lbg5qib0qlna5zg9la";
+    };
+  });
+
 in
 buildPythonPackage rec {
   pname = "ansible-core";
@@ -42,9 +57,6 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace lib/ansible/executor/task_executor.py \
       --replace "[python," "["
-
-    substituteInPlace requirements.txt \
-      --replace "resolvelib >= 0.5.3, < 0.6.0" "resolvelib"
   '';
 
   nativeBuildInputs = [
@@ -59,7 +71,7 @@ buildPythonPackage rec {
     jinja2
     packaging
     pyyaml
-    resolvelib
+    resolvelib-0_5
     # optional dependencies
     junit-xml
     lxml
