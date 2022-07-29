From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.commitizen: 2.21.2 -> 2.29.2
Date: Fri, 29 Jul 2022 17:56:38 +0000
Message-ID: <183751.patch.8e66ff7ed921@nixpkgs.nixlore.dev>
In-Reply-To: <183751@nixpkgs.nixlore.dev>
References: <183751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183751/commits/8e66ff7ed9216d090f158aa0dfdd203538e16a5e
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/commitizen/default.nix             | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/commitizen/default.nix b/pkgs/applications/version-management/commitizen/default.nix
index 38aca7350a6c..f6a52466d68d 100644
--- a/pkgs/applications/version-management/commitizen/default.nix
+++ b/pkgs/applications/version-management/commitizen/default.nix
@@ -16,6 +16,7 @@
 , termcolor
 , tomlkit
 , typing-extensions
+, chardet
 
 , argcomplete, fetchPypi
 }:
@@ -34,13 +35,13 @@ in
 
 buildPythonApplication rec {
   pname = "commitizen";
-  version = "2.21.2";
+  version = "2.29.2";
 
   src = fetchFromGitHub {
     owner = "commitizen-tools";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-7S676bpSrlAqpbgDj9nAo0WjeitbbHoYc693MJm35Js=";
+    hash = "sha256-4mK+GA1rfctJkMv4ZMfXE/qih/9fF0kwT6bIcLVB/Bk=";
     deepClone = true;
   };
 
@@ -49,6 +50,7 @@ buildPythonApplication rec {
   nativeBuildInputs = [ poetry ];
 
   propagatedBuildInputs = [
+    chardet
     termcolor
     questionary
     colorama
@@ -85,6 +87,8 @@ buildPythonApplication rec {
     "test_bump_on_git_with_hooks_no_verify_disabled"
     "test_bump_on_git_with_hooks_no_verify_enabled"
     "test_bump_patch_increment"
+    "test_bump_pre_commit_changelog"
+    "test_bump_pre_commit_changelog_fails_always"
     "test_bump_tag_exists_raises_exception"
     "test_bump_when_bumpping_is_not_support"
     "test_bump_when_version_inconsistent_in_version_files"
