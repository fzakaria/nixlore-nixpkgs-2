From: "Van Tuan Vo" <mail@tuan-vo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/klipper: Fix working of assertion
Date: Mon, 21 Mar 2022 19:00:55 +0000
Message-ID: <165151.patch.c8b873fcd8f1@nixpkgs.nixlore.dev>
In-Reply-To: <165151@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151/commits/c8b873fcd8f12e33dd399b4d69cd02324cd389b8
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bernardo Meurer <bernardo@meurer.org>
---
 nixos/modules/services/misc/klipper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index 4e7b4e9c8f75..e5a88155b67f 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -103,7 +103,7 @@ in
       }
       {
         assertion = foldl (a: b: a && b) true (mapAttrsToList (mcu: _: mcu != null -> (hasAttrByPath [ "${mcu}" "serial" ] cfg.settings)) cfg.firmware);
-        message = "Option klipper.settings.$mcu.serial is not set when klipper.firmware.$mcu is specified";
+        message = "Option klipper.settings.$mcu.serial must be set when klipper.firmware.$mcu is specified";
       }
     ];
 
