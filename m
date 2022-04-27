From: "Pawel Lipski" <pawel.p.lipski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-machete: add pytest-mock and pytestCheckHook to checkInputs
Date: Wed, 27 Apr 2022 16:55:58 +0000
Message-ID: <170646.patch.58fb27e4a11e@nixpkgs.nixlore.dev>
In-Reply-To: <170646@nixpkgs.nixlore.dev>
References: <170646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170646/commits/58fb27e4a11eb48de5250bb8af3744ec6fd41330
X-GitHub-Login: PawelLipski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/git-machete/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-machete/default.nix b/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
index 792dee051fd0..4f774f5b2f4a 100644
--- a/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonApplication
-, pytest
+, pytest-mock
+, pytestCheckHook
 , fetchFromGitHub
 , installShellFiles
 , git
@@ -22,7 +23,7 @@ buildPythonApplication rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  checkInputs = [ git pytest ];
+  checkInputs = [ git pytest-mock pytestCheckHook ];
 
   postInstall = ''
     installShellCompletion --bash --name git-machete completion/git-machete.completion.bash
