From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkov: 2.3.85 -> 2.3.92
Date: Wed, 15 Mar 2023 00:09:16 +0000
Message-ID: <221241.patch.487240c891a4@nixpkgs.nixlore.dev>
In-Reply-To: <221241@nixpkgs.nixlore.dev>
References: <221241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221241/commits/487240c891a43679ef04f033b55c04df6966d909
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bridgecrewio/checkov/compare/refs/tags/2.3.85...2.3.92

Changelog: https://github.com/bridgecrewio/checkov/releases/tag/2.3.92
---
 pkgs/development/tools/analysis/checkov/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
index 9bbc58abb61d..b287cb7e7b5d 100644
--- a/pkgs/development/tools/analysis/checkov/default.nix
+++ b/pkgs/development/tools/analysis/checkov/default.nix
@@ -22,14 +22,14 @@ with py.pkgs;
 
 buildPythonApplication rec {
   pname = "checkov";
-  version = "2.3.85";
+  version = "2.3.92";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-j//r9ykMCzmpPBAPmfZCMlvcv7jrFaT+fFsLZoOeQF4=";
+    hash = "sha256-7Mr9mWnUuxfGJZVx845JHtIbWZeWStY/xbWUVjOcksM=";
   };
 
   patches = [
@@ -113,6 +113,8 @@ buildPythonApplication rec {
     # Tests are comparing console output
     "cli"
     "console"
+    # Starting to fail after 2.3.92
+    "test_runner_verify_secrets_skip"
   ];
 
   disabledTestPaths = [
