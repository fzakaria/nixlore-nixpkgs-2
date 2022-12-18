From: "Paul Nicholson" <brenix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fix completions
Date: Sun, 18 Dec 2022 18:29:21 +0000
Message-ID: <206734.patch.44fd01955de1@nixpkgs.nixlore.dev>
In-Reply-To: <206734@nixpkgs.nixlore.dev>
References: <206734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206734/commits/44fd01955de1fad19ea13f76761b127b221361dd
X-GitHub-Login: brenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/cluster/helmfile/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helmfile/default.nix b/pkgs/applications/networking/cluster/helmfile/default.nix
index df9bfab41333..bbdf841c86c4 100644
--- a/pkgs/applications/networking/cluster/helmfile/default.nix
+++ b/pkgs/applications/networking/cluster/helmfile/default.nix
@@ -22,9 +22,14 @@ buildGoModule rec {
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
+    mkdir completions
+    $out/bin/helmfile completion bash > completions/helmfile || true
+    $out/bin/helmfile completion zsh > completions/_helmfile || true
+    $out/bin/helmfile completion fish > completions/helmfile.fish || true
     installShellCompletion --cmd helmfile \
-      --bash ./autocomplete/helmfile_bash_autocomplete  \
-      --zsh ./autocomplete/helmfile_zsh_autocomplete
+      --bash completions/helmfile  \
+      --zsh completions/_helmfile \
+      --fish completions/helmfile.fish
   '';
 
   meta = {
