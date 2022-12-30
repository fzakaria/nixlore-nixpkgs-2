From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-machete: add changelog to meta
Date: Fri, 30 Dec 2022 10:32:10 +0000
Message-ID: <208337.patch.ed9016bc71d3@nixpkgs.nixlore.dev>
In-Reply-To: <208337@nixpkgs.nixlore.dev>
References: <208337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208337/commits/ed9016bc71d302e2c1bf6da3d2c5beddfa4f1258
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-machete/default.nix           | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-machete/default.nix b/pkgs/applications/version-management/git-machete/default.nix
index 97fee6dea254..0212ea9b89d1 100644
--- a/pkgs/applications/version-management/git-machete/default.nix
+++ b/pkgs/applications/version-management/git-machete/default.nix
@@ -18,12 +18,16 @@ buildPythonApplication rec {
     owner = "virtuslab";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-K9oJvvESHWCJFSgqycA7N4cG7WbTDwXZExnXUs4Qlp8=";
+    hash = "sha256-K9oJvvESHWCJFSgqycA7N4cG7WbTDwXZExnXUs4Qlp8=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
 
-  checkInputs = [ git pytest-mock pytestCheckHook ];
+  checkInputs = [
+    git
+    pytest-mock
+    pytestCheckHook
+  ];
 
   postInstall = ''
     installShellCompletion --bash --name git-machete completion/git-machete.completion.bash
@@ -42,6 +46,7 @@ buildPythonApplication rec {
   meta = with lib; {
     homepage = "https://github.com/VirtusLab/git-machete";
     description = "Git repository organizer and rebase/merge workflow automation tool";
+    changelog = "https://github.com/VirtusLab/git-machete/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ blitz ];
   };
