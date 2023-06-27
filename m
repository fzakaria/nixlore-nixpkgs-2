From: "jooooscha" <57965027+jooooscha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/misc/gollum.nix
Date: Tue, 27 Jun 2023 13:50:18 +0000
Message-ID: <240132.patch.077bf7ebbaf1@nixpkgs.nixlore.dev>
In-Reply-To: <240132@nixpkgs.nixlore.dev>
References: <240132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240132/commits/077bf7ebbaf1a302c308c2df7c28175d9161923e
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
