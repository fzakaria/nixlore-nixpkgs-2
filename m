From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] nixos/fossil-server: set isSystemUser=true for cfg.user
Date: Sat, 31 Oct 2020 11:39:03 +0000
Message-ID: <102221.patch.976fea141ab8@nixpkgs.nixlore.dev>
In-Reply-To: <102221@nixpkgs.nixlore.dev>
References: <102221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102221/commits/976fea141ab83d6aa11100abfe0976834b09028d
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/fossil-server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/development/fossil-server.nix b/nixos/modules/services/development/fossil-server.nix
index 5073f4c4ce69..6bc6f1c2e833 100644
--- a/nixos/modules/services/development/fossil-server.nix
+++ b/nixos/modules/services/development/fossil-server.nix
@@ -124,6 +124,7 @@ in
     users.users.${cfg.user} = {
       description     = "Fossil server user";
       group           = cfg.group;
+      isSystemUser    = true;
     };
 
     users.groups.${cfg.group} = {
