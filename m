From: "Joseph Long" <me@joseph-long.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] vagrant-guest: use security.sudo.wheelNeedsPassword instead of configFile
Date: Tue, 20 Oct 2020 04:33:19 +0000
Message-ID: <101120.patch.1305cc40feda@nixpkgs.nixlore.dev>
In-Reply-To: <101120@nixpkgs.nixlore.dev>
References: <101120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101120/commits/1305cc40feda4de62ed8c3af0abc7c1f19af662b
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vagrant-guest.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/nixos/modules/virtualisation/vagrant-guest.nix b/nixos/modules/virtualisation/vagrant-guest.nix
index dff4ebb2049b..cf561c56d997 100644
--- a/nixos/modules/virtualisation/vagrant-guest.nix
+++ b/nixos/modules/virtualisation/vagrant-guest.nix
@@ -31,13 +31,5 @@
     ];
   };
 
-  security.sudo.configFile = ''
-      Defaults:root,%wheel env_keep+=LOCALE_ARCHIVE
-      Defaults:root,%wheel env_keep+=NIX_PATH
-      Defaults:root,%wheel env_keep+=TERMINFO_DIRS
-      Defaults env_keep+=SSH_AUTH_SOCK
-      Defaults lecture = never
-      root   ALL=(ALL) SETENV: ALL
-      %wheel ALL=(ALL) NOPASSWD: ALL, SETENV: ALL
-    '';
+  security.sudo.wheelNeedsPassword = false;
 }
