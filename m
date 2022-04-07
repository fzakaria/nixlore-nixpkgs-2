From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/shellhub-agent: use package internally, avoiding it in PATH
Date: Thu, 07 Apr 2022 21:43:46 +0000
Message-ID: <167775.patch.fcb69a858359@nixpkgs.nixlore.dev>
In-Reply-To: <167775@nixpkgs.nixlore.dev>
References: <167775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167775/commits/fcb69a858359f7b7fe453c06697f6e4200a4d2d4
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 nixos/modules/services/networking/shellhub-agent.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/networking/shellhub-agent.nix b/nixos/modules/services/networking/shellhub-agent.nix
index 4ec59754bfb4..57825945d9f7 100644
--- a/nixos/modules/services/networking/shellhub-agent.nix
+++ b/nixos/modules/services/networking/shellhub-agent.nix
@@ -95,8 +95,6 @@ in
         ExecStart = "${cfg.package}/bin/agent";
       };
     };
-
-    environment.systemPackages = [ cfg.package ];
   };
 }
 
