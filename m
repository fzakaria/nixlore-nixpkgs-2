From: =?utf-8?q?Stephan_He=C3=9Felmann?= <shesselm@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helm-ls: fix completion cmd
Date: Sat, 22 Apr 2023 21:25:05 +0000
Message-ID: <227689.patch.80d42840e819@nixpkgs.nixlore.dev>
In-Reply-To: <227689@nixpkgs.nixlore.dev>
References: <227689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227689/commits/80d42840e8195dd3622833513b44261c9bc01392
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/language-servers/helm-ls/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/language-servers/helm-ls/default.nix b/pkgs/development/tools/language-servers/helm-ls/default.nix
index b40b2662843e..1fb0c77d9e3a 100644
--- a/pkgs/development/tools/language-servers/helm-ls/default.nix
+++ b/pkgs/development/tools/language-servers/helm-ls/default.nix
@@ -29,7 +29,7 @@ buildGoModule rec {
 
   postInstall = ''
     mv $out/bin/helm-ls $out/bin/helm_ls
-    installShellCompletion --cmd roxctl \
+    installShellCompletion --cmd helm_ls \
       --bash <($out/bin/helm_ls completion bash) \
       --fish <($out/bin/helm_ls completion fish) \
       --zsh <($out/bin/helm_ls completion zsh)
