From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mastodon: set environment for mastodon-init-dirs
Date: Fri, 12 Feb 2021 16:27:00 +0000
Message-ID: <112917.patch.23ef16bcbf4e@nixpkgs.nixlore.dev>
In-Reply-To: <112917@nixpkgs.nixlore.dev>
References: <112917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112917/commits/23ef16bcbf4ecb4189720b5246f3bdd1c98ac195
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mastodon-init-dirs should have the same environment as the other
services, as it also calls rake. Especially RAILS_ENV was missing.
---
 nixos/modules/services/web-apps/mastodon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 47da8b9867a3..92b1be963bf7 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -367,6 +367,7 @@ in {
       '' else "") + ''
         EOF
       '';
+      environment = env;
       serviceConfig = {
         Type = "oneshot";
         User = cfg.user;
