From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-machete: add a simple version test
Date: Thu, 22 Jul 2021 22:02:38 +0000
Message-ID: <131141.patch.290599fbb133@nixpkgs.nixlore.dev>
In-Reply-To: <131141@nixpkgs.nixlore.dev>
References: <131141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131141/commits/290599fbb133f45c6f67d9832e49c24f471be908
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-machete/default.nix                  | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/version-management/git-and-tools/git-machete/default.nix b/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
index 5913bb33c307..d73ae5c960f4 100644
--- a/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
@@ -2,6 +2,7 @@
 , installShellFiles, pbr
 , flake8, mock, pycodestyle, pylint, tox
 , nix-update-script
+, testVersion, git-machete
 }:
 
 buildPythonApplication rec {
@@ -29,6 +30,12 @@ buildPythonApplication rec {
     updateScript = nix-update-script {
       attrPath = pname;
     };
+
+    tests = {
+      version = testVersion {
+        package = git-machete;
+      };
+    };
   };
 
   meta = with lib; {
