From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] nixos/nomad: add mkIf for StateDirectory
Date: Mon, 18 Jan 2021 14:14:54 +0000
Message-ID: <109768.patch.b80c4544592f@nixpkgs.nixlore.dev>
In-Reply-To: <109768@nixpkgs.nixlore.dev>
References: <109768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109768/commits/b80c4544592fe8cf665c4e76b91f912c50877c51
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nomad.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
index 10fe63f8425a..0845b4f97b88 100644
--- a/nixos/modules/services/networking/nomad.nix
+++ b/nixos/modules/services/networking/nomad.nix
@@ -135,12 +135,11 @@ in
           OOMScoreAdjust = -1000;
           Restart = "on-failure";
           RestartSec = 2;
-          # Agrees with the default `data_dir = "/var/lib/nomad"` in `settings` above.
-          StateDirectory = "nomad";
           TasksMax = "infinity";
           User = optionalString cfg.dropPrivileges "nomad";
         }
         (mkIf cfg.enableDocker { SupplementaryGroups = "docker"; }) # space-separated string
+        (mkIf (cfg.settings.data_dir == "/var/lib/nomad") { StateDirectory = "nomad"; })
       ];
 
       unitConfig = {
