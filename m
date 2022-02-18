From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh: enable check phase and package tests
Date: Fri, 18 Feb 2022 14:38:05 +0000
Message-ID: <160630.patch.b17ce9a46ba8@nixpkgs.nixlore.dev>
In-Reply-To: <160630@nixpkgs.nixlore.dev>
References: <160630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160630/commits/b17ce9a46ba85d1e9ccdee7e1c895a9d50661a04
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/gh/default.nix   | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/gh/default.nix b/pkgs/applications/version-management/git-and-tools/gh/default.nix
index 3774b43d37dc..e97f4ba525f6 100644
--- a/pkgs/applications/version-management/git-and-tools/gh/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/gh/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, buildGoModule, installShellFiles }:
+{ lib, fetchFromGitHub, buildGoModule, installShellFiles, testVersion, git, gh }:
 
 buildGoModule rec {
   pname = "gh";
@@ -27,6 +27,10 @@ buildGoModule rec {
     runHook postBuild
   '';
 
+  checkInputs = [
+    git
+  ];
+
   installPhase = ''
     runHook preInstall
     install -Dm755 bin/gh -t $out/bin
@@ -39,8 +43,9 @@ buildGoModule rec {
     runHook postInstall
   '';
 
-  # fails with `unable to find git executable in PATH`
-  doCheck = false;
+  passthru.tests.version = testVersion {
+    package = gh;
+  };
 
   meta = with lib; {
     description = "GitHub CLI tool";
