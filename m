From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/rpcbind: don't run as nogroup
Date: Thu, 15 Apr 2021 18:59:59 +0000
Message-ID: <119559.patch.b8232cdfe7f8@nixpkgs.nixlore.dev>
In-Reply-To: <119559@nixpkgs.nixlore.dev>
References: <119559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119559/commits/b8232cdfe7f8350a404ad7afb4819ea7cc7ab9f5
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/rpcbind.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/rpcbind.nix b/nixos/modules/services/networking/rpcbind.nix
index 0a5df6987092..7df9abaf4ea6 100644
--- a/nixos/modules/services/networking/rpcbind.nix
+++ b/nixos/modules/services/networking/rpcbind.nix
@@ -38,9 +38,8 @@ with lib;
     };
 
     users.users.rpc = {
-      group = "nogroup";
+      group = "rpc";
       uid = config.ids.uids.rpc;
     };
   };
-
 }
