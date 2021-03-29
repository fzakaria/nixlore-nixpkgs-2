From: "Vladimir Serov" <me@cab404.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/sane: added lp and avahi group
Date: Mon, 29 Mar 2021 16:47:43 +0000
Message-ID: <117952.patch.dbce98009eeb@nixpkgs.nixlore.dev>
In-Reply-To: <117952@nixpkgs.nixlore.dev>
References: <117952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117952/commits/dbce98009eebb6d184469922b19afd59919fe66a
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HP AIO printers require lp group to use hplip (IIUC)
Avahi is required so saned can broadcast _sane_port._tcp (doesn't work on
current version yet)
---
 nixos/modules/services/hardware/sane.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index 29e5fbaee6bc..f5ff56bcc7c8 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -153,6 +153,7 @@ in
       users.users.scanner = {
         uid = config.ids.uids.scanner;
         group = "scanner";
+        extraGroups = [ "lp" ] ++ (optionals config.services.avahi.enable [ "avahi" ]);
       };
     })
   ];
