From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] fixup! nixos/modules: Add timetagger service
Date: Sun, 20 Aug 2023 13:39:21 +0000
Message-ID: <250356.patch.ff5d061757c7@nixpkgs.nixlore.dev>
In-Reply-To: <250356@nixpkgs.nixlore.dev>
References: <250356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250356/commits/ff5d061757c7daa5b4c44243889b3146e1e1b240
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/timetagger.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
index 1766c125ba4d..dd7ecb596c3b 100644
--- a/nixos/modules/services/web-apps/timetagger.nix
+++ b/nixos/modules/services/web-apps/timetagger.nix
@@ -39,12 +39,8 @@ in {
 
     systemd.services.timetagger = {
       description = "Timetagger server";
-      wants = [ "network-online.service" ];
       wantedBy = [ "multi-user.target" ];
-      after = [
-        "network.target"
-        "network-online.target"
-      ];
+      after = [ "network.target" ];
       serviceConfig = {
         Type = "simple";
         DynamicUser = true;
