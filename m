From: "Tracy Wadleigh" <tracy@compoundeye.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add command completion.
Date: Wed, 15 Dec 2021 17:50:47 +0000
Message-ID: <150868.patch.22e73a40a555@nixpkgs.nixlore.dev>
In-Reply-To: <150868@nixpkgs.nixlore.dev>
References: <150868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150868/commits/22e73a40a555797f71c857eb9ef0efb89d2a928d
X-GitHub-Login: twadleigh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/dvc/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/version-management/dvc/default.nix b/pkgs/applications/version-management/dvc/default.nix
index fe099582e03c..5f07ddf3c3e4 100644
--- a/pkgs/applications/version-management/dvc/default.nix
+++ b/pkgs/applications/version-management/dvc/default.nix
@@ -1,6 +1,7 @@
 { lib
 , python3Packages
 , fetchFromGitHub
+, installShellFiles
 }:
 
 with python3Packages;
@@ -179,6 +180,7 @@ buildPythonApplication rec {
   nativeBuildInputs = [
     setuptools-scm
     setuptools-scm-git-archive
+    installShellFiles
   ];
 
   propagatedBuildInputs = [
@@ -222,6 +224,15 @@ buildPythonApplication rec {
 
   doCheck = false;
 
+  # generate and install command completions
+  postInstall = ''
+    for shl in bash zsh
+    do
+      $out/bin/dvc completion -s $shl > dvc.$shl
+      installShellCompletion dvc.$shl
+    done
+  '';
+
   meta = with lib; {
     description = "Version Control System for Machine Learning Projects";
     license = licenses.asl20;
