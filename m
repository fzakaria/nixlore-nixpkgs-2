From: "Michael Livshin" <repo@cmm.kakpryg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system76-scheduler: don't enable unconditionally
Date: Wed, 03 May 2023 07:37:03 +0000
Message-ID: <229617.patch.11b851718e9f@nixpkgs.nixlore.dev>
In-Reply-To: <229617@nixpkgs.nixlore.dev>
References: <229617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229617/commits/11b851718e9f78462eccfdcc70bdc5449b4a3c86
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops :(
---
 nixos/modules/services/desktops/system76-scheduler.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
index 93bd503eae50..267b528cc5dd 100644
--- a/nixos/modules/services/desktops/system76-scheduler.nix
+++ b/nixos/modules/services/desktops/system76-scheduler.nix
@@ -226,7 +226,7 @@ in {
     };
   };
 
-  config = {
+  config = mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     services.dbus.packages = [ cfg.package ];
 
