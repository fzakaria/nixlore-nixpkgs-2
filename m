From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/nix-serve: don't run as nogroup
Date: Thu, 15 Apr 2021 18:59:56 +0000
Message-ID: <119559.patch.8c786e2cf149@nixpkgs.nixlore.dev>
In-Reply-To: <119559@nixpkgs.nixlore.dev>
References: <119559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119559/commits/8c786e2cf1499c9d764675e8739935db9a1e45a0
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nix-serve.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nix-serve.nix b/nixos/modules/services/networking/nix-serve.nix
index 347d87b3f385..005e1891db6b 100644
--- a/nixos/modules/services/networking/nix-serve.nix
+++ b/nixos/modules/services/networking/nix-serve.nix
@@ -69,7 +69,7 @@ in
         ExecStart = "${pkgs.nix-serve}/bin/nix-serve " +
           "--listen ${cfg.bindAddress}:${toString cfg.port} ${cfg.extraParams}";
         User = "nix-serve";
-        Group = "nogroup";
+        Group = "nix-serve";
       };
     };
 
@@ -77,5 +77,6 @@ in
       description = "Nix-serve user";
       uid = config.ids.uids.nix-serve;
     };
+    users.groups.nix-serve = {};
   };
 }
