From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flyctl: add "fly" alias
Date: Thu, 18 Aug 2022 09:04:28 +0000
Message-ID: <187247.patch.4e030e5221f7@nixpkgs.nixlore.dev>
In-Reply-To: <187247@nixpkgs.nixlore.dev>
References: <187247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187247/commits/4e030e5221f7a3d2858cab0ae8b22e1a2174a95b
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This alias is installed by the upstream install script: https://fly.io/install.sh
---
 pkgs/development/web/flyctl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/web/flyctl/default.nix b/pkgs/development/web/flyctl/default.nix
index 5ecb5c5b9469..430621059893 100644
--- a/pkgs/development/web/flyctl/default.nix
+++ b/pkgs/development/web/flyctl/default.nix
@@ -42,6 +42,7 @@ buildGoModule rec {
       --bash <($out/bin/flyctl completion bash) \
       --fish <($out/bin/flyctl completion fish) \
       --zsh <($out/bin/flyctl completion zsh)
+     ln -s $out/bin/flyctl $out/bin/fly
   '';
 
   passthru.tests.version = testers.testVersion {
