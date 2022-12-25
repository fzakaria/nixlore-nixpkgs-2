From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] networking/nftables: ensure deletions
Date: Sun, 25 Dec 2022 23:59:52 +0000
Message-ID: <207758.patch.369e18f1c78c@nixpkgs.nixlore.dev>
In-Reply-To: <207758@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758/commits/369e18f1c78c6f7b5b67b177430a2c347eae5375
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nftables.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index 5397917d0cec..0e4cd6fa1503 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -292,7 +292,7 @@ in
         RemainAfterExit = true;
         ExecStart = [ ensureDeletions rulesScript ];
         ExecStartPost = saveDeletionsScript;
-        ExecReload = [ rulesScript saveDeletionsScript ];
+        ExecReload = [ ensureDeletions rulesScript saveDeletionsScript ];
         ExecStop = [ deletionsScriptVar cleanupDeletionsScript ];
         StateDirectory = "nftables";
       };
