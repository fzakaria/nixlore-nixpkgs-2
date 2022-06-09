From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cachix-agent: set USER to please cachix
Date: Thu, 09 Jun 2022 16:08:57 +0000
Message-ID: <177054.patch.f38fd4699273@nixpkgs.nixlore.dev>
In-Reply-To: <177054@nixpkgs.nixlore.dev>
References: <177054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177054/commits/f38fd4699273f0182cf6bc97a231877d0036959e
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/cachix-agent/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/system/cachix-agent/default.nix b/nixos/modules/services/system/cachix-agent/default.nix
index 496e0b90355b..f11d80d244d2 100644
--- a/nixos/modules/services/system/cachix-agent/default.nix
+++ b/nixos/modules/services/system/cachix-agent/default.nix
@@ -47,6 +47,7 @@ in {
       wantedBy = [ "multi-user.target" ];
       # don't restart while changing
       reloadIfChanged = true;
+      environment.USER = "root";
       serviceConfig = {
         Restart = "on-failure";
         EnvironmentFile = cfg.credentialsFile;
