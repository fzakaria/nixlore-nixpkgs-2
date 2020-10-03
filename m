From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssm-agent: remove bad user declaration
Date: Sat, 03 Oct 2020 23:57:44 +0000
Message-ID: <99518.patch.32a2ead1445e@nixpkgs.nixlore.dev>
In-Reply-To: <99518@nixpkgs.nixlore.dev>
References: <99518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99518/commits/32a2ead1445e6955666343209f3c903ba61c97ba
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SSM agent was running as root, anyway. Current Amazon Linux 2
images run the ssm-agent process as root, so there's little point
creating an ssm-user and giving it NOPASSWD: sudo access.
---
 nixos/modules/services/misc/ssm-agent.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/misc/ssm-agent.nix b/nixos/modules/services/misc/ssm-agent.nix
index 00e806695fd5..a6ee4db93b1c 100644
--- a/nixos/modules/services/misc/ssm-agent.nix
+++ b/nixos/modules/services/misc/ssm-agent.nix
@@ -29,8 +29,6 @@ in {
 
   config = mkIf cfg.enable {
     systemd.services.ssm-agent = {
-      users.extraUsers.ssm-user = {};
-
       inherit (cfg.package.meta) description;
       after    = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
