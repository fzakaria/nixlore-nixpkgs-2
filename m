From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slimserver: Fix user creation
Date: Fri, 02 Jul 2021 10:58:28 +0000
Message-ID: <128977.patch.d2352585bce9@nixpkgs.nixlore.dev>
In-Reply-To: <128977@nixpkgs.nixlore.dev>
References: <128977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128977/commits/d2352585bce945043dc8c44c831ec74d2c2c1c91
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8bfd84cf3c63b32299430cb15e53501922af893c)
---
 nixos/modules/services/audio/slimserver.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/slimserver.nix b/nixos/modules/services/audio/slimserver.nix
index 8f94a2b49404..21632919699c 100644
--- a/nixos/modules/services/audio/slimserver.nix
+++ b/nixos/modules/services/audio/slimserver.nix
@@ -63,6 +63,7 @@ in {
         description = "Slimserver daemon user";
         home = cfg.dataDir;
         group = "slimserver";
+        isSystemUser = true;
       };
       groups.slimserver = {};
     };
