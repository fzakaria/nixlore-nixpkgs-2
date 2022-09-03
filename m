From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/teamspeak3: restart on failure
Date: Sat, 03 Sep 2022 12:58:19 +0000
Message-ID: <189594.patch.592d13693e84@nixpkgs.nixlore.dev>
In-Reply-To: <189594@nixpkgs.nixlore.dev>
References: <189594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189594/commits/592d13693e845d52daeeb6cab8d46e192d9a9c3b
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevents transient failures such as

> failed to register local accounting service
---
 nixos/modules/services/networking/teamspeak3.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/teamspeak3.nix b/nixos/modules/services/networking/teamspeak3.nix
index 3be9fb31ec79..f09ef1a959ed 100644
--- a/nixos/modules/services/networking/teamspeak3.nix
+++ b/nixos/modules/services/networking/teamspeak3.nix
@@ -152,6 +152,7 @@ in
         WorkingDirectory = cfg.dataDir;
         User = user;
         Group = group;
+        Restart = "on-failure";
       };
     };
   };
