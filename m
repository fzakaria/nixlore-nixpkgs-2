From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add imagemagick to exwm's emacs
Date: Tue, 04 Aug 2020 09:51:19 +0000
Message-ID: <94648.patch.65b65b3eafc5@nixpkgs.nixlore.dev>
In-Reply-To: <94648@nixpkgs.nixlore.dev>
References: <94648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94648/commits/65b65b3eafc57bdeab77cd0ea26603bb2402184a
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/exwm.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/exwm.nix b/nixos/modules/services/x11/window-managers/exwm.nix
index dc1d957c1709..42c55e76e0c6 100644
--- a/nixos/modules/services/x11/window-managers/exwm.nix
+++ b/nixos/modules/services/x11/window-managers/exwm.nix
@@ -12,7 +12,8 @@ let
     ''}
   '';
   packages = epkgs: cfg.extraPackages epkgs ++ [ epkgs.exwm ];
-  exwm-emacs = pkgs.emacsWithPackages packages;
+  emacs = pkgs.emacs.override { imagemagick = pkgs.imagemagickBig; };
+  exwm-emacs = (pkgs.emacsPackagesNgGen emacs).emacsWithPackages packages;
 in
 
 {
