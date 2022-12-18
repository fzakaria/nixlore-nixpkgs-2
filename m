From: "Paul Nicholson" <brenix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Simplify completion generation
Date: Sun, 18 Dec 2022 18:29:22 +0000
Message-ID: <206734.patch.93cc4c648db0@nixpkgs.nixlore.dev>
In-Reply-To: <206734@nixpkgs.nixlore.dev>
References: <206734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206734/commits/93cc4c648db07dcd062d804fe72118dc5a3dae66
X-GitHub-Login: brenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/helmfile/default.nix            | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helmfile/default.nix b/pkgs/applications/networking/cluster/helmfile/default.nix
index bbdf841c86c4..f82cc39c1d66 100644
--- a/pkgs/applications/networking/cluster/helmfile/default.nix
+++ b/pkgs/applications/networking/cluster/helmfile/default.nix
@@ -22,14 +22,10 @@ buildGoModule rec {
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
-    mkdir completions
-    $out/bin/helmfile completion bash > completions/helmfile || true
-    $out/bin/helmfile completion zsh > completions/_helmfile || true
-    $out/bin/helmfile completion fish > completions/helmfile.fish || true
     installShellCompletion --cmd helmfile \
-      --bash completions/helmfile  \
-      --zsh completions/_helmfile \
-      --fish completions/helmfile.fish
+      --bash <($out/bin/helmfile completion bash) \
+      --fish <($out/bin/helmfile completion fish) \
+      --zsh <($out/bin/helmfile completion zsh)
   '';
 
   meta = {
