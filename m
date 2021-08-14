From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/73] nixos/sourcehut: fix OnCalendar
Date: Sat, 14 Aug 2021 11:11:05 +0000
Message-ID: <133984.patch.96e103cfe303@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984/commits/96e103cfe3036f5dec1f2dd053c6a3b10f351b70
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/sourcehut/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
index e6565e292f7d..d4d8b2218e8a 100644
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -994,7 +994,7 @@ in
       webhooks = true;
       extraTimers.gitsrht-periodic = {
         service = baseService;
-        timerConfig.OnCalendar = ["20min"];
+        timerConfig.OnCalendar = ["*:0/20"];
       };
       extraConfig = mkMerge [
         {
@@ -1080,7 +1080,7 @@ in
       webhooks = true;
       extraTimers.hgsrht-periodic = {
         service = baseService;
-        timerConfig.OnCalendar = ["20min"];
+        timerConfig.OnCalendar = ["*:0/20"];
       };
       extraTimers.hgsrht-clonebundles = mkIf cfg.hg.cloneBundles {
         service = baseService;
