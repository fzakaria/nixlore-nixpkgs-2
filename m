From: "greizgh" <greizgh@ephax.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] seahub: build python path from overridden python
Date: Sun, 31 Jul 2022 11:28:21 +0000
Message-ID: <184202.patch.cd32e3cd88de@nixpkgs.nixlore.dev>
In-Reply-To: <184202@nixpkgs.nixlore.dev>
References: <184202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184202/commits/cd32e3cd88de94af3083fc9bea8e2e9a66bc4f9e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
(cherry picked from commit 070ce98ddaa40c86aa0d72f868b155a62bc2d360)
---
 pkgs/applications/networking/seahub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/seahub/default.nix b/pkgs/applications/networking/seahub/default.nix
index 35e9d1d087ba..235b3026a6d2 100644
--- a/pkgs/applications/networking/seahub/default.nix
+++ b/pkgs/applications/networking/seahub/default.nix
@@ -70,7 +70,7 @@ python.pkgs.buildPythonApplication rec {
 
   passthru = {
     inherit python;
-    pythonPath = python3.pkgs.makePythonPath propagatedBuildInputs;
+    pythonPath = python.pkgs.makePythonPath propagatedBuildInputs;
     tests = {
       inherit (nixosTests) seafile;
     };
