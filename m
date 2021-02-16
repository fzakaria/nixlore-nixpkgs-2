From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] nixos/sourcehut: use originBase for logs
Date: Tue, 16 Feb 2021 00:38:39 +0000
Message-ID: <113244.patch.ab2c09a8a20b@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244/commits/ab2c09a8a20bfeab17a853980fa563f01836c6bc
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/sourcehut/builds.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/sourcehut/builds.nix b/nixos/modules/services/misc/sourcehut/builds.nix
index 39607d44077a..e228665784e0 100644
--- a/nixos/modules/services/misc/sourcehut/builds.nix
+++ b/nixos/modules/services/misc/sourcehut/builds.nix
@@ -203,7 +203,7 @@ in
       "builds.sr.ht::worker".timeout = mkDefault "3m";
     };
 
-    services.nginx.virtualHosts."logs.sr.ht" =
+    services.nginx.virtualHosts."logs.${cfg.originBase}" =
       if scfg.enableWorker then {
         listen = with builtins; let address = split ":" cfg.settings."builds.sr.ht::worker".name;
         in [{ addr = elemAt address 0; port = lib.toInt (elemAt address 2); }];
