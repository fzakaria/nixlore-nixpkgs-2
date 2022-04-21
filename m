From: "Arthur Koziel" <arthur@arthurkoziel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl: add fish completions
Date: Thu, 21 Apr 2022 01:52:39 +0000
Message-ID: <169508.patch.c688a9438878@nixpkgs.nixlore.dev>
In-Reply-To: <169508@nixpkgs.nixlore.dev>
References: <169508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169508/commits/c688a94388787ca80ce898dfaaed7e23b4a9aaaf
X-GitHub-Login: arthurk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install completions for fish shell
---
 pkgs/applications/networking/cluster/kubernetes/kubectl.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/kubernetes/kubectl.nix b/pkgs/applications/networking/cluster/kubernetes/kubectl.nix
index b1c15458543d..ae8db695b9fe 100644
--- a/pkgs/applications/networking/cluster/kubernetes/kubectl.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/kubectl.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
 
     installShellCompletion --cmd kubectl \
       --bash <($out/bin/kubectl completion bash) \
+      --fish <($out/bin/kubectl completion fish) \
       --zsh <($out/bin/kubectl completion zsh)
     runHook postInstall
   '';
