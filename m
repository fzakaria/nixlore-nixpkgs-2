From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/safeeyes: add `safeeyes` to the global path
Date: Wed, 22 Sep 2021 11:15:21 +0000
Message-ID: <138931.patch.f59c862770b6@nixpkgs.nixlore.dev>
In-Reply-To: <138931@nixpkgs.nixlore.dev>
References: <138931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138931/commits/f59c862770b68756f3248b85870fc2179e2a4c82
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be needed for e.g. the settings dialog to work properly.
---
 nixos/modules/services/misc/safeeyes.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/safeeyes.nix b/nixos/modules/services/misc/safeeyes.nix
index ed2dae69a9fe..638218d8bb00 100644
--- a/nixos/modules/services/misc/safeeyes.nix
+++ b/nixos/modules/services/misc/safeeyes.nix
@@ -26,6 +26,8 @@ in
 
   config = mkIf cfg.enable {
 
+    environment.systemPackages = [ pkgs.safeeyes ];
+
     systemd.user.services.safeeyes = {
       description = "Safeeyes";
 
