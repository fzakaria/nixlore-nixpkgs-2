From: "dadada" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dokuwiki: fix path to ACL
Date: Mon, 03 Aug 2020 21:42:30 +0000
Message-ID: <94624.patch.938bd67988a7@nixpkgs.nixlore.dev>
In-Reply-To: <94624@nixpkgs.nixlore.dev>
References: <94624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94624/commits/938bd67988a71ed73533325fb679065ac2fb6ed7
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/dokuwiki.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
index 76e18266a273..ef07373ffd38 100644
--- a/nixos/modules/services/web-apps/dokuwiki.nix
+++ b/nixos/modules/services/web-apps/dokuwiki.nix
@@ -95,7 +95,7 @@ let
 
       aclFile = mkOption {
         type = with types; nullOr str;
-        default = if (config.aclUse && config.acl == null) then "/var/lib/dokuwiki/${name}/users.auth.php" else null;
+        default = if (config.aclUse && config.acl == null) then "/var/lib/dokuwiki/${name}/acl.auth.php" else null;
         description = ''
           Location of the dokuwiki acl rules. Mutually exclusive with services.dokuwiki.acl
           Mutually exclusive with services.dokuwiki.acl which is preferred.
