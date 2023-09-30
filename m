From: "Yuchen Guo" <yguo@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] connman: add RuntimeDirectory service option
Date: Sat, 30 Sep 2023 10:49:59 +0000
Message-ID: <258178.patch.3415c0f954fb@nixpkgs.nixlore.dev>
In-Reply-To: <258178@nixpkgs.nixlore.dev>
References: <258178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258178/commits/3415c0f954fb3af78263afc2570890b1c792b4bc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option creates /var/run/connman path.  Without this option,
connman will overwrite /etc/resolv.conf and making a custom DNS server
impossible to use, as in:

  Cannot create /var/run/connman/resolv.conf falling back to /etc/resolv.conf

Signed-off-by: Yuchen Guo <yguo@posteo.net>
---
 nixos/modules/services/networking/connman.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/connman.nix b/nixos/modules/services/networking/connman.nix
index 498991419579..610cca02e06f 100644
--- a/nixos/modules/services/networking/connman.nix
+++ b/nixos/modules/services/networking/connman.nix
@@ -119,6 +119,7 @@ in {
           "--nodaemon"
         ] ++ optional enableIwd "--wifi=iwd_agent"
           ++ cfg.extraFlags);
+        RuntimeDirectory = "connman";
         StandardOutput = "null";
       };
     };
