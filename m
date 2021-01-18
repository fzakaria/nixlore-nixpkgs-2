From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] nixos/nomad: remove User setting entirely
Date: Mon, 18 Jan 2021 14:15:02 +0000
Message-ID: <109768.patch.c7c3b9e4ae13@nixpkgs.nixlore.dev>
In-Reply-To: <109768@nixpkgs.nixlore.dev>
References: <109768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109768/commits/c7c3b9e4ae1396ee7c8291794a69141ff40508e3
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nomad.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
index 60fefa2a1da3..9f1b443b89bc 100644
--- a/nixos/modules/services/networking/nomad.nix
+++ b/nixos/modules/services/networking/nomad.nix
@@ -137,7 +137,6 @@ in
           Restart = "on-failure";
           RestartSec = 2;
           TasksMax = "infinity";
-          User = optionalString cfg.dropPrivileges "nomad";
         }
         (mkIf cfg.enableDocker {
           SupplementaryGroups = "docker"; # space-separated string
