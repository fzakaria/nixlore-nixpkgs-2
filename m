From: "jooooscha" <57965027+jooooscha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/misc/gollum.nix
Date: Thu, 29 Jun 2023 18:57:46 +0000
Message-ID: <240586.patch.bfa2098f677b@nixpkgs.nixlore.dev>
In-Reply-To: <240586@nixpkgs.nixlore.dev>
References: <240586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240586/commits/bfa2098f677bb8234a955b5c3c9e62a8b2bd4aa2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Kerstin <kerstin@erictapen.name>
(cherry picked from commit 05885a166b4ee787693d28ce1b7f7c8ccdd79e71)
---
 nixos/modules/services/misc/gollum.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
index d0c0621fba2c..b73528abaf65 100644
--- a/nixos/modules/services/misc/gollum.nix
+++ b/nixos/modules/services/misc/gollum.nix
@@ -114,7 +114,7 @@ in
       isSystemUser = true;
     };
 
-    users.groups.gollum = mkIf (cfg.group == "gollum") { };
+    users.groups."${cfg.group}" = { };
 
     systemd.tmpfiles.rules = [
       "d '${cfg.stateDir}' - ${config.users.users.gollum.name} ${config.users.groups.gollum.name} - -"
