From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] nixos/fossil-server: add cfg.repository to ReadWritePaths
Date: Sat, 31 Oct 2020 11:39:05 +0000
Message-ID: <102221.patch.02756a7a2537@nixpkgs.nixlore.dev>
In-Reply-To: <102221@nixpkgs.nixlore.dev>
References: <102221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102221/commits/02756a7a2537dd55baad012ff449622b64e565dd
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise Fossil can't write to the repository file/repositories directory
---
 nixos/modules/services/development/fossil-server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/development/fossil-server.nix b/nixos/modules/services/development/fossil-server.nix
index 65d94999ced9..cd4f9d269a1a 100644
--- a/nixos/modules/services/development/fossil-server.nix
+++ b/nixos/modules/services/development/fossil-server.nix
@@ -168,6 +168,7 @@ in
         # Sandboxing (sorted by occurrence in https://www.freedesktop.org/software/systemd/man/systemd.exec.html)
         ProtectSystem = "strict";
         ProtectHome = mkDefault true;
+        ReadWritePaths = [ cfg.repository ];
         PrivateTmp = true;
         PrivateDevices = true;
         ProtectHostname = true;
