From: "Mikl Kurkov" <mkurkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ssm-agent: fix service configuration
Date: Fri, 02 Oct 2020 17:40:28 +0000
Message-ID: <99404.patch.0c18bdd9097f@nixpkgs.nixlore.dev>
In-Reply-To: <99404@nixpkgs.nixlore.dev>
References: <99404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99404/commits/0c18bdd9097f059ae32274b15fc39bf50eb8d15b
X-GitHub-Login: mkurkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ssm-agent.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ssm-agent.nix b/nixos/modules/services/misc/ssm-agent.nix
index 00e806695fd5..103b61594b1e 100644
--- a/nixos/modules/services/misc/ssm-agent.nix
+++ b/nixos/modules/services/misc/ssm-agent.nix
@@ -29,7 +29,6 @@ in {
 
   config = mkIf cfg.enable {
     systemd.services.ssm-agent = {
-      users.extraUsers.ssm-user = {};
 
       inherit (cfg.package.meta) description;
       after    = [ "network.target" ];
@@ -43,5 +42,7 @@ in {
         RestartSec = "15min";
       };
     };
+
+    users.extraUsers.ssm-user = {};
   };
 }
