From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Revert "nixos/asf: set restrictive home permissions"
Date: Fri, 03 Jun 2022 16:30:09 +0000
Message-ID: <176133.patch.28379c3a5124@nixpkgs.nixlore.dev>
In-Reply-To: <176133@nixpkgs.nixlore.dev>
References: <176133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176133/commits/28379c3a5124758f8adf79f9d20e8d332c854eaf
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 16f28933e7f6b980a5a3c896aeb02f435db63a84.
---
 nixos/modules/services/games/asf.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
index 31a112d6c74b..0660e3737479 100644
--- a/nixos/modules/services/games/asf.nix
+++ b/nixos/modules/services/games/asf.nix
@@ -159,7 +159,6 @@ in
     users = {
       users.asf = {
         home = cfg.dataDir;
-        homeMode = "700";
         isSystemUser = true;
         group = "asf";
         description = "Archis-Steam-Farm service user";
