From: "sweenu" <brunoinec@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] locate: change default localuser when using m/plocate
Date: Mon, 14 Feb 2022 15:43:19 +0000
Message-ID: <159999.patch.10ed7ae5f881@nixpkgs.nixlore.dev>
In-Reply-To: <159999@nixpkgs.nixlore.dev>
References: <159999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159999/commits/10ed7ae5f881a58dd6d6d9a451ed8aec9e826a11
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/locate.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
index 66a49b0b888f..02bf31242c61 100644
--- a/nixos/modules/misc/locate.nix
+++ b/nixos/modules/misc/locate.nix
@@ -70,7 +70,7 @@ in
 
     localuser = mkOption {
       type = nullOr str;
-      default = "nobody";
+      default = if isMorPLocate then null else "nobody";
       description = ''
         The user to search non-network directories as, using
         <command>su</command>.
@@ -246,7 +246,7 @@ in
     };
 
     warnings = optional (isMorPLocate && cfg.localuser != null)
-      "mlocate does not support the services.locate.localuser option; updatedb will run as root. (Silence with services.locate.localuser = null.)"
+      "mlocate does not support the services.locate.localuser option; updatedb will run as root."
     ++ optional (isFindutils && cfg.pruneNames != [ ])
       "findutils locate does not support pruning by directory component"
     ++ optional (isFindutils && cfg.pruneBindMounts)
