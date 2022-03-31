From: "Pavel Borzenkov" <pavel@borzenkov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glab: generate shell completion files during postInstall
Date: Thu, 31 Mar 2022 15:01:40 +0000
Message-ID: <166580.patch.ae0a15624aa5@nixpkgs.nixlore.dev>
In-Reply-To: <166580@nixpkgs.nixlore.dev>
References: <166580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166580/commits/ae0a15624aa5500cbe6785efea5d5d70488c8ea6
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-and-tools/glab/default.nix     | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/glab/default.nix b/pkgs/applications/version-management/git-and-tools/glab/default.nix
index 69e950867631..65b7e52837ea 100644
--- a/pkgs/applications/version-management/git-and-tools/glab/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/glab/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, stdenv }:
 
 buildGoModule rec {
   pname = "glab";
@@ -24,6 +24,12 @@ buildGoModule rec {
 
   subPackages = [ "cmd/glab" ];
 
+  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+    mkdir -p $out/share/{bash-completion/completions,zsh/site-functions}
+    $out/bin/glab completion --shell bash > $out/share/bash-completion/completions/glab
+    $out/bin/glab completion --shell zsh > $out/share/zsh/site-functions/_glab
+  '';
+
   meta = with lib; {
     description = "An open-source GitLab command line tool";
     license = licenses.mit;
