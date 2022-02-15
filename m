From: "Pawel Lipski" <pawel.p.lipski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-machete: remove postCheck and references to pytest
Date: Tue, 15 Feb 2022 21:45:33 +0000
Message-ID: <160223.patch.43feb0f89896@nixpkgs.nixlore.dev>
In-Reply-To: <160223@nixpkgs.nixlore.dev>
References: <160223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160223/commits/43feb0f898962c9919258505ca34a3db94feb38c
X-GitHub-Login: PawelLipski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-machete/default.nix     | 25 +------------------
 1 file changed, 1 insertion(+), 24 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-machete/default.nix b/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
index 69e1c2b065e1..829ebedc1e8e 100644
--- a/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , installShellFiles
 , git
-, pytest
 , nix-update-script
 , testVersion
 , git-machete
@@ -22,29 +21,7 @@ buildPythonApplication rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  checkInputs = [ git pytest ];
-
-  ### Maybe not needed at all? since `python setup.py test` is executed anyway?
-  /*
-  Executing setuptoolsCheckPhase
-  running test
-  WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
-  running egg_info
-  writing git_machete.egg-info/PKG-INFO
-  writing dependency_links to git_machete.egg-info/dependency_links.txt
-  writing top-level names to git_machete.egg-info/top_level.txt
-  reading manifest file 'git_machete.egg-info/SOURCES.txt'
-  reading manifest template 'MANIFEST.in'
-  adding license file 'LICENSE'
-  writing manifest file 'git_machete.egg-info/SOURCES.txt'
-  running build_ext
-  test_add (git_machete.tests.functional.test_machete.MacheteTester)
-  Verify behaviour of a 'git machete add' command. ... ok
-  ....
-  */
-  postCheck = ''
-    pytest
-  '';
+  checkInputs = [ git ];
 
   postInstall = ''
     installShellCompletion --bash --name git-machete completion/git-machete.completion.bash
