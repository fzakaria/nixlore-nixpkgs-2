From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/borgbackup: specify systemd WorkingDirectory"
Date: Sun, 05 Dec 2021 10:07:12 +0000
Message-ID: <148689.patch.bc550e43c8eb@nixpkgs.nixlore.dev>
In-Reply-To: <148689@nixpkgs.nixlore.dev>
References: <148689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148689/commits/bc550e43c8ebc78f81d071a09ea3e36686731613
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 62ab77a322514cfcd24d7cfd41c7e00c9a20f0b8.

This broke nixosTests.borgbackup:
https://github.com/NixOS/nixpkgs/pull/143995#issuecomment-985136152

(cherry picked from commit ac8a9c3f03e11faba46d75a3b52a63a74ea725cc)
---
 nixos/modules/services/backup/borgbackup.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index b2147c1bbfc9..220c571b927e 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -152,7 +152,6 @@ let
       serviceConfig = {
         # The service's only task is to ensure that the specified path exists
         Type = "oneshot";
-        WorkingDirectory = cfg.path;
       };
       wantedBy = [ "multi-user.target" ];
     };
