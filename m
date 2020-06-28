From: "Groggy" <groggy@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/resolved: fix systemd-resolve user group assignment
Date: Sun, 28 Jun 2020 15:24:14 +0000
Message-ID: <91727.patch.4732987c726f@nixpkgs.nixlore.dev>
In-Reply-To: <91727@nixpkgs.nixlore.dev>
References: <91727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91727/commits/4732987c726fb44c2818cc5d847a5ebdc6471092
X-GitHub-Login: Groggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index b024f9cf5ee9..84bc9b78076c 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -136,7 +136,7 @@ in
       }
     ];
 
-    users.users.resolved.group = "systemd-resolve";
+    users.users.systemd-resolve.group = "systemd-resolve";
 
     # add resolve to nss hosts database if enabled and nscd enabled
     # system.nssModules is configured in nixos/modules/system/boot/systemd.nix
