From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/version-management/git-and-tools/glab/default.nix
Date: Sun, 10 Apr 2022 19:07:05 +0000
Message-ID: <168166.patch.97b3200ea465@nixpkgs.nixlore.dev>
In-Reply-To: <168166@nixpkgs.nixlore.dev>
References: <168166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168166/commits/97b3200ea4657e7aa17b9ca69eef9779d522544d
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/glab/default.nix                  | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/glab/default.nix b/pkgs/applications/version-management/git-and-tools/glab/default.nix
index a9f65b60f456..70d82410997c 100644
--- a/pkgs/applications/version-management/git-and-tools/glab/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/glab/default.nix
@@ -26,13 +26,12 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  postInstall =
-    lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
-      for shell in bash zsh fish; do
-        $out/bin/glab completion -s $shell > glab.$shell
-        installShellCompletion glab.$shell
-      done
-    '';
+  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+    installShellCompletion --cmd glab \
+      --bash <($out/bin/glab completion -s bash) \
+      --fish <($out/bin/glab completion -s fish) \
+      --zsh <($out/bin/glab completion -s zsh)
+  '';
 
   meta = with lib; {
     description = "An open-source GitLab command line tool";
