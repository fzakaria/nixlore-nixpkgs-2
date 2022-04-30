From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/console: inird -> initrd
Date: Sat, 30 Apr 2022 21:43:30 +0000
Message-ID: <171062.patch.b29e3bb89289@nixpkgs.nixlore.dev>
In-Reply-To: <171062@nixpkgs.nixlore.dev>
References: <171062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171062/commits/b29e3bb89289a0a831471dd28fd18023957c7b16
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/console.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 69101bca3f21..b60fc55851da 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -183,7 +183,7 @@ in
         ];
       })
 
-      (mkIf (cfg.earlySetup && !config.boot.inird.systemd.enable) {
+      (mkIf (cfg.earlySetup && !config.boot.initrd.systemd.enable) {
         boot.initrd.extraUtilsCommands = ''
           mkdir -p $out/share/consolefonts
           ${if substring 0 1 cfg.font == "/" then ''
