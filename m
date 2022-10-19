From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] borgbackup: Specify dependencies correctly
Date: Wed, 19 Oct 2022 04:32:23 +0000
Message-ID: <196696.patch.bb617585ab45@nixpkgs.nixlore.dev>
In-Reply-To: <196696@nixpkgs.nixlore.dev>
References: <196696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196696/commits/bb617585ab45fd196585b52389ac1acb1f09623b
X-GitHub-Login: rvem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it says:

Failed to add dependency on borgbackup-job-albali, ignoring: Invalid argument
---
 nixos/modules/services/backup/borgbackup.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 990459e2d57c..9c02a6b80861 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -113,7 +113,7 @@ let
 
   mkCheckService = name: cfg: nameValuePair "borgbackup-check-${name}" rec {
       description = "Check BorgBackup repository ${name}";
-      after = [ "borgbackup-job-${name}" ];
+      after = [ "borgbackup-job-${name}.service" ];
       conflicts = after;
       path = with pkgs; [ borgbackup openssh ];
       serviceConfig = {
