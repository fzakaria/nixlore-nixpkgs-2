From: "Craig Hall" <ch9871@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/hostapd: Remove blank default for cfg.interface
Date: Sat, 20 Jun 2020 19:56:25 +0000
Message-ID: <91188.patch.4822155d49fb@nixpkgs.nixlore.dev>
In-Reply-To: <91188@nixpkgs.nixlore.dev>
References: <91188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91188/commits/4822155d49fba8bd8adec7212b6c71517b60e10e
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaving this blank leads to a confusing error about systemd unit dependencies.
---
 nixos/modules/services/networking/hostapd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
index 5d73038363a9..0a26c466bb0e 100644
--- a/nixos/modules/services/networking/hostapd.nix
+++ b/nixos/modules/services/networking/hostapd.nix
@@ -66,7 +66,6 @@ in
       };
 
       interface = mkOption {
-        default = "";
         example = "wlp2s0";
         description = ''
           The interfaces <command>hostapd</command> will use.
