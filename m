From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/shellhub-agent: use package internally, avoiding it in PATH
Date: Wed, 13 Apr 2022 19:00:52 +0000
Message-ID: <168518.patch.497a1ca06f58@nixpkgs.nixlore.dev>
In-Reply-To: <168518@nixpkgs.nixlore.dev>
References: <168518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168518/commits/497a1ca06f58db919ee727aa51b4933513e2d08d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
(cherry picked from commit fcb69a858359f7b7fe453c06697f6e4200a4d2d4)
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
 
