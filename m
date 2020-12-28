From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] consul: remove duplicate service keys
Date: Mon, 28 Dec 2020 23:02:29 +0000
Message-ID: <107853.patch.3b910df04fcf@nixpkgs.nixlore.dev>
In-Reply-To: <107853@nixpkgs.nixlore.dev>
References: <107853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107853/commits/3b910df04fcf0b1c139c5df38d78b3afaafc4791
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/consul.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index c261ccf35eb5..c7b57dbac18c 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -179,8 +179,6 @@ in
           ExecStop = optionalString cfg.leaveOnStop "${cfg.package}/bin/consul leave";
           PermissionsStartOnly = true;
           User = optionalString cfg.dropPrivileges "consul";
-          Restart = "on-failure";
-          TimeoutStartSec = "infinity";
           DynamicUser = cfg.dropPrivileges;
           Type = "notify";
           KillMode = "process";
