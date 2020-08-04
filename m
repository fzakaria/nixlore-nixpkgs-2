From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] borgbackup: Clarify type of backupCommand and set a default
Date: Tue, 04 Aug 2020 22:15:35 +0000
Message-ID: <94685.patch.ac7c2e8bb4b7@nixpkgs.nixlore.dev>
In-Reply-To: <94685@nixpkgs.nixlore.dev>
References: <94685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94685/commits/ac7c2e8bb4b709c19b69d09f1f6a9ebba121c9f1
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgbackup.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index ad3a8b15fa33..79dff6400f59 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -256,7 +256,8 @@ in {
           };
 
           backupCommand = mkOption {
-            type = types.str;
+            type = with types; nullOr str;
+            default = null;
             description = ''
               Backup the stdout of this program instead of filesystem paths.
               You must set <option>paths</option> to <literal>-</literal>
