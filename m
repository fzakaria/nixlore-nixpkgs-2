From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] fixup! nixos/modules: Add timetagger service
Date: Sun, 20 Aug 2023 13:39:22 +0000
Message-ID: <250356.patch.6843a398fac8@nixpkgs.nixlore.dev>
In-Reply-To: <250356@nixpkgs.nixlore.dev>
References: <250356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250356/commits/6843a398fac8a1e204d8606e6064067ea2ea6a0d
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/timetagger.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
index dd7ecb596c3b..4e4a8591f1a3 100644
--- a/nixos/modules/services/web-apps/timetagger.nix
+++ b/nixos/modules/services/web-apps/timetagger.nix
@@ -49,7 +49,7 @@ in {
         RuntimeDirectoryPreserve = true;
 
         Environment = {
-          TIMETAGGER_BIND = "${cfg.address}:${cfg.port}";
+          TIMETAGGER_BIND = "${cfg.address}:${toString cfg.port}";
         };
 
         ExecStart = "${cfg.packages}/bin/timetagger start";
