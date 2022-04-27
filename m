From: "Pawel Lipski" <pawel.p.lipski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-machete: updates to 3.9.0
Date: Wed, 27 Apr 2022 16:55:57 +0000
Message-ID: <170646.patch.e83884a9e9ce@nixpkgs.nixlore.dev>
In-Reply-To: <170646@nixpkgs.nixlore.dev>
References: <170646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170646/commits/e83884a9e9ce88e98ea4f35354ffffd1368a4ba1
X-GitHub-Login: PawelLipski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git-machete/default.nix   | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-machete/default.nix b/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
index 6b6da70bb942..792dee051fd0 100644
--- a/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonApplication
+, pytest
 , fetchFromGitHub
 , installShellFiles
 , git
@@ -21,7 +22,7 @@ buildPythonApplication rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  checkInputs = [ git ];
+  checkInputs = [ git pytest ];
 
   postInstall = ''
     installShellCompletion --bash --name git-machete completion/git-machete.completion.bash
