From: "Evgeny Kurnevsky" <kurnevsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/swap: allow luks discards if swap discards are enabled
Date: Tue, 06 Jul 2021 07:29:03 +0000
Message-ID: <129408.patch.11c0384bf056@nixpkgs.nixlore.dev>
In-Reply-To: <129408@nixpkgs.nixlore.dev>
References: <129408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129408/commits/11c0384bf0563718806e92d83fbd23e588231f10
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/swap.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
index a37b46b8c468..faf4d2bde74b 100644
--- a/nixos/modules/config/swap.nix
+++ b/nixos/modules/config/swap.nix
@@ -215,7 +215,7 @@ in
                   fi
                 ''}
                 ${optionalString sw.randomEncryption.enable ''
-                  cryptsetup plainOpen -c ${sw.randomEncryption.cipher} -d ${sw.randomEncryption.source} ${sw.device} ${sw.deviceName}
+                  cryptsetup plainOpen -c ${sw.randomEncryption.cipher} -d ${sw.randomEncryption.source} ${optionalString (sw.discardPolicy != null) "--allow-discards"} ${sw.device} ${sw.deviceName}
                   mkswap ${sw.realDevice}
                 ''}
               '';
