From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/uptime-kuma: add ping in path
Date: Sat, 21 Jan 2023 21:55:22 +0000
Message-ID: <212001.patch.601f1d199e3b@nixpkgs.nixlore.dev>
In-Reply-To: <212001@nixpkgs.nixlore.dev>
References: <212001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212001/commits/601f1d199e3ba5dd336cb9af34c0664a1dcdd30b
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/uptime-kuma.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/uptime-kuma.nix b/nixos/modules/services/monitoring/uptime-kuma.nix
index 3dfbfe3652cf..814e5aaaf57d 100644
--- a/nixos/modules/services/monitoring/uptime-kuma.nix
+++ b/nixos/modules/services/monitoring/uptime-kuma.nix
@@ -48,7 +48,7 @@ in
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       environment = cfg.settings;
-      path = lib.mkIf cfg.appriseSupport (with pkgs; [ apprise ]);
+      path = with pkgs; [ unixtools.ping ] ++ (lib.optional cfg.appriseSupport apprise);
       serviceConfig = {
         Type = "simple";
         StateDirectory = "uptime-kuma";
