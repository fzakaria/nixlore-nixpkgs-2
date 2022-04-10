From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glab: install shell completions
Date: Sun, 10 Apr 2022 19:07:04 +0000
Message-ID: <168166.patch.704cc7398e8a@nixpkgs.nixlore.dev>
In-Reply-To: <168166@nixpkgs.nixlore.dev>
References: <168166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168166/commits/704cc7398e8ae1122de6275fa51823aebe33bcf6
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/glab/default.nix                   | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/glab/default.nix b/pkgs/applications/version-management/git-and-tools/glab/default.nix
index 69e950867631..a9f65b60f456 100644
--- a/pkgs/applications/version-management/git-and-tools/glab/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/glab/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles, stdenv }:
 
 buildGoModule rec {
   pname = "glab";
@@ -24,6 +24,16 @@ buildGoModule rec {
 
   subPackages = [ "cmd/glab" ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall =
+    lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+      for shell in bash zsh fish; do
+        $out/bin/glab completion -s $shell > glab.$shell
+        installShellCompletion glab.$shell
+      done
+    '';
+
   meta = with lib; {
     description = "An open-source GitLab command line tool";
     license = licenses.mit;
