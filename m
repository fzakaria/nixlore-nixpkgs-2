From: =?utf-8?q?Josef_Kemetm=C3=BCller?= <josef.kemetmueller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jupyter: set isSystemUser
Date: Thu, 13 May 2021 11:01:18 +0000
Message-ID: <122812.patch.909e41d0e36d@nixpkgs.nixlore.dev>
In-Reply-To: <122812@nixpkgs.nixlore.dev>
References: <122812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122812/commits/909e41d0e36daa32634d555c5e85b5a055361d94
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the following error:

    Exactly one of users.users.jupyter.isSystemUser and
    users.users.jupyter.isNormalUser must be set.
---
 nixos/modules/services/development/jupyter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
index 6a5fd6b2940e..9ebf9b288ab7 100644
--- a/nixos/modules/services/development/jupyter/default.nix
+++ b/nixos/modules/services/development/jupyter/default.nix
@@ -197,6 +197,7 @@ in {
         home = "/var/lib/jupyter";
         createHome = true;
         useDefaultShell = true; # needed so that the user can start a terminal.
+        isSystemUser = true;
       };
     })
   ];
