From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] borgbackup: Specify dependencies correctly
Date: Mon, 13 Jun 2022 08:22:09 +0000
Message-ID: <177486.patch.0dd8a4d34eca@nixpkgs.nixlore.dev>
In-Reply-To: <177486@nixpkgs.nixlore.dev>
References: <177486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177486/commits/0dd8a4d34ecaa664d041beb97dccb5608556b7bd
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it says:

Failed to add dependency on borgbackup-job-albali, ignoring: Invalid argument
---
 nixos/modules/services/backup/borgbackup.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index b8c501794257..38c57fffae53 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -115,7 +115,7 @@ let
 
   mkCheckService = name: cfg: nameValuePair "borgbackup-check-${name}" rec {
       description = "Check BorgBackup repository ${name}";
-      after = [ "borgbackup-job-${name}" ];
+      after = [ "borgbackup-job-${name}.service" ];
       conflicts = after;
       path = with pkgs; [ borgbackup openssh ];
       serviceConfig = {
