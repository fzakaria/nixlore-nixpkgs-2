From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/cluster/weave-gitops/default.nix
Date: Fri, 12 May 2023 07:33:37 +0000
Message-ID: <231426.patch.bef01bd426b7@nixpkgs.nixlore.dev>
In-Reply-To: <231426@nixpkgs.nixlore.dev>
References: <231426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231426/commits/bef01bd426b765bbd389968a4fb4aabd1f00e20c
X-GitHub-Login: NULLx76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/weave-gitops/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/weave-gitops/default.nix b/pkgs/applications/networking/cluster/weave-gitops/default.nix
index bd1eda870ea4..3133fdb3ca53 100644
--- a/pkgs/applications/networking/cluster/weave-gitops/default.nix
+++ b/pkgs/applications/networking/cluster/weave-gitops/default.nix
@@ -20,10 +20,10 @@ buildGoModule rec {
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-  installShellCompletion \
-    --bash <($out/bin/gitops completion bash 2>/dev/null) \
-    --fish <($out/bin/gitops completion fish 2>/dev/null) \
-    --zsh <($out/bin/gitops completion zsh 2>/dev/null)
+    installShellCompletion --cmd gitops \
+      --bash <($out/bin/gitops completion bash 2>/dev/null) \
+      --fish <($out/bin/gitops completion fish 2>/dev/null) \
+      --zsh <($out/bin/gitops completion zsh 2>/dev/null)
   '';
 
   meta = with lib; {
