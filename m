From: "Matt Layher" <mdlayher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/corerad: use SIGHUP to restart the service
Date: Sat, 08 Aug 2020 18:27:51 +0000
Message-ID: <94953.patch.2d26e6c60f83@nixpkgs.nixlore.dev>
In-Reply-To: <94953@nixpkgs.nixlore.dev>
References: <94953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94953/commits/2d26e6c60f8367d00dac11131f2aff079d6a770b
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matt Layher <mdlayher@gmail.com>
---
 nixos/modules/services/networking/corerad.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
index 1c414c53a983..d90a5923bc62 100644
--- a/nixos/modules/services/networking/corerad.nix
+++ b/nixos/modules/services/networking/corerad.nix
@@ -81,6 +81,7 @@ in {
         NotifyAccess = "main";
         ExecStart = "${getBin cfg.package}/bin/corerad -c=${cfg.configFile}";
         Restart = "on-failure";
+        RestartKillSignal = "SIGHUP";
       };
     };
   };
