From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/firefox-syncserver: remove unnecessary service option
Date: Mon, 19 Dec 2022 11:39:28 +0000
Message-ID: <206846.patch.37590c984d49@nixpkgs.nixlore.dev>
In-Reply-To: <206846@nixpkgs.nixlore.dev>
References: <206846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206846/commits/37590c984d496040f97f50b6eed2b1840be7fbb8
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stderr does not exist as a systemd option (StandardError would've been
correct), but since "journal" is the default by association this mistake
never had any effect. just remove the key entirely.
---
 nixos/modules/services/networking/firefox-syncserver.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
index d9e42ab7aea3..9733fb16d903 100644
--- a/nixos/modules/services/networking/firefox-syncserver.nix
+++ b/nixos/modules/services/networking/firefox-syncserver.nix
@@ -256,7 +256,6 @@ in
         User = defaultUser;
         Group = defaultUser;
         ExecStart = "${cfg.package}/bin/syncserver --config ${configFile}";
-        Stderr = "journal";
         EnvironmentFile = lib.mkIf (cfg.secrets != null) "${cfg.secrets}";
 
         # hardening
