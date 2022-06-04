From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hub: use buildGoModule
Date: Sat, 04 Jun 2022 14:08:07 +0000
Message-ID: <176249.patch.cea9ae553b7e@nixpkgs.nixlore.dev>
In-Reply-To: <176249@nixpkgs.nixlore.dev>
References: <176249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176249/commits/cea9ae553b7ebbc1caeffbf92a4c53b75d220b66
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/hub/default.nix             | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/hub/default.nix b/pkgs/applications/version-management/git-and-tools/hub/default.nix
index 9d63642dcb33..49a066b8aad4 100644
--- a/pkgs/applications/version-management/git-and-tools/hub/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/hub/default.nix
@@ -1,14 +1,9 @@
-{ lib, buildGoPackage, fetchFromGitHub, git, groff, installShellFiles, unixtools, nixosTests }:
+{ lib, buildGoModule, fetchFromGitHub, git, groff, installShellFiles, unixtools, nixosTests }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "hub";
   version = "2.14.2";
 
-  goPackagePath = "github.com/github/hub";
-
-  # Only needed to build the man-pages
-  excludedPackages = [ "github.com/github/hub/md2roff-bin" ];
-
   src = fetchFromGitHub {
     owner = "github";
     repo = pname;
@@ -16,7 +11,7 @@ buildGoPackage rec {
     sha256 = "1qjab3dpia1jdlszz3xxix76lqrm4zbmqzd9ymld7h06awzsg2vh";
   };
 
-  nativeBuildInputs = [ groff installShellFiles unixtools.col ];
+  vendorSha256 = null;
 
   postPatch = ''
     patchShebangs .
@@ -24,8 +19,16 @@ buildGoPackage rec {
     substituteInPlace commands/args.go --replace "Executable:  \"git\"" "Executable:  \"${git}/bin/git\""
   '';
 
+  # Only needed to build the man-pages
+  excludedPackages = [ "md2roff-bin" ];
+
+  nativeBuildInputs = [ groff installShellFiles unixtools.col ];
+
+  ldflags = [ "-s" "-w" ];
+
+  doCheck = false;
+
   postInstall = ''
-    cd go/src/${goPackagePath}
     installShellCompletion --zsh --name _hub etc/hub.zsh_completion
     installShellCompletion --bash --name hub etc/hub.bash_completion.sh
     installShellCompletion --fish --name hub.fish etc/hub.fish_completion
@@ -39,9 +42,8 @@ buildGoPackage rec {
 
   meta = with lib; {
     description = "Command-line wrapper for git that makes you better at GitHub";
-    license = licenses.mit;
     homepage = "https://hub.github.com/";
+    license = licenses.mit;
     maintainers = with maintainers; [ globin ];
-    platforms = with platforms; unix;
   };
 }
