From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] dvc: 2.10.2 -> 2.12.0
Date: Mon, 04 Jul 2022 16:08:25 +0000
Message-ID: <180137.patch.30c34254603c@nixpkgs.nixlore.dev>
In-Reply-To: <180137@nixpkgs.nixlore.dev>
References: <180137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180137/commits/30c34254603c5a61ae5e861034456f2a35083692
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/dvc/default.nix        | 53 +++++--------------
 1 file changed, 12 insertions(+), 41 deletions(-)

diff --git a/pkgs/applications/version-management/dvc/default.nix b/pkgs/applications/version-management/dvc/default.nix
index e3e0cb319014..382f08f7afcb 100644
--- a/pkgs/applications/version-management/dvc/default.nix
+++ b/pkgs/applications/version-management/dvc/default.nix
@@ -8,57 +8,24 @@
 , enableSSH ? false
 }:
 
-let
-  py = python3.override {
-    packageOverrides = self: super: {
-
-      grandalf = super.grandalf.overridePythonAttrs (oldAttrs: rec {
-        version = "0.6";
-        src = fetchFromGitHub {
-          owner = "bdcht";
-          repo = "grandalf";
-          rev = "v${version}";
-          hash = "sha256-T4pVzjz1WbfBA2ybN4IRK73PD/eb83YUW0BZrBESNLg=";
-        };
-        postPatch = ''
-          substituteInPlace setup.py \
-            --replace "setup_requires=['pytest-runner',]," ""
-        '';
-      });
-
-      scmrepo = super.scmrepo.overridePythonAttrs (oldAttrs: rec {
-        version = "0.0.19";
-        src = fetchFromGitHub {
-          owner = "iterative";
-          repo = "scmrepo";
-          rev = "refs/tags/${version}";
-          hash = "sha256-f/KV3NfIumkZcg9r421QhdyPU/274aAU4b78myi+fFY=";
-        };
-      });
-
-    };
-  };
-in
-with py.pkgs;
-
-buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "dvc";
-  version = "2.10.2";
+  version = "2.12.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "iterative";
     repo = pname;
     rev = version;
-    hash = "sha256-boaQSg0jajWQZKB5wvcP2musVR2/pifT4pU64Y5hiQ0=";
+    hash = "sha256-d1Tjqomr8Lcf+X+LZgi0wHlxXBUqHq/nAzDBbrxHAl4=";
   };
 
-  nativeBuildInputs = with py.pkgs; [
+  nativeBuildInputs = with python3.pkgs; [
     setuptools-scm
     setuptools-scm-git-archive
   ];
 
-  propagatedBuildInputs = with py.pkgs; [
+  propagatedBuildInputs = with python3.pkgs; [
     aiohttp-retry
     appdirs
     colorama
@@ -69,6 +36,7 @@ buildPythonApplication rec {
     distro
     dpath
     dvclive
+    dvc-data
     dvc-render
     flatten-dict
     flufl_lock
@@ -97,19 +65,17 @@ buildPythonApplication rec {
     voluptuous
     zc_lockfile
   ] ++ lib.optional enableGoogle [
-    google-cloud-storage
     gcsfs
+    google-cloud-storage
   ] ++ lib.optional enableAWS [
     aiobotocore
     boto3
     s3fs
   ] ++ lib.optional enableAzure [
-    # adlfs
     azure-identity
     knack
   ] ++ lib.optional enableSSH [
     bcrypt
-    sshfs
   ] ++ lib.optionals (pythonOlder "3.8") [
     importlib-metadata
   ] ++ lib.optionals (pythonOlder "3.9") [
@@ -117,6 +83,11 @@ buildPythonApplication rec {
   ];
 
   postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace "grandalf==0.6" "grandalf" \
+      --replace "scmrepo==0.0.25" "scmrepo" \
+      --replace "dvc-data==0.0.16" "dvc-data" \
+      --replace "dvc-render==0.0.6" "dvc-render"
     substituteInPlace dvc/daemon.py \
       --subst-var-by dvc "$out/bin/dcv"
   '';
