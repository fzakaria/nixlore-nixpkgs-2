From: "TommyLuco" <77845290+TommyLuco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update greetd.nix
Date: Sat, 08 Jan 2022 13:21:06 +0000
Message-ID: <154005.patch.3afd59f3284c@nixpkgs.nixlore.dev>
In-Reply-To: <154005@nixpkgs.nixlore.dev>
References: <154005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154005/commits/3afd59f3284c97573c245b1de61ca865bbbd77a3
X-GitHub-Login: TommyLuco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VT default = 7;
This should be the default to prevent systemd messages appearing in the greeter. Especially when using tuigreet.
TTY1 is in use for systemd message and the default TTY.
---
 nixos/modules/services/display-managers/greetd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
index 895961707d36..c712256c6236 100644
--- a/nixos/modules/services/display-managers/greetd.nix
+++ b/nixos/modules/services/display-managers/greetd.nix
@@ -34,7 +34,7 @@ in
 
     vt = mkOption  {
       type = types.int;
-      default = 1;
+      default = 7;
       description = ''
         The virtual console (tty) that greetd should use. This option also disables getty on that tty.
       '';
