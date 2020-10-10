From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/xmonad: add lassulus and xaverdh as maintainers
Date: Sat, 10 Oct 2020 12:00:48 +0000
Message-ID: <100141.patch.7389407490e3@nixpkgs.nixlore.dev>
In-Reply-To: <100141@nixpkgs.nixlore.dev>
References: <100141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100141/commits/7389407490e3691bcdbd97d680b4e843ceda5609
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/xmonad.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
index 2eea9ee644d2..b9013ca1ff9f 100644
--- a/nixos/modules/services/x11/window-managers/xmonad.nix
+++ b/nixos/modules/services/x11/window-managers/xmonad.nix
@@ -22,8 +22,9 @@ let
   } cfg.config;
 
   xmonad = if (cfg.config != null) then xmonad-config else xmonad-vanilla;
-in
-{
+in {
+  meta.maintainers = with maintainers; [ lassulus xaverdh ];
+
   options = {
     services.xserver.windowManager.xmonad = {
       enable = mkEnableOption "xmonad";
