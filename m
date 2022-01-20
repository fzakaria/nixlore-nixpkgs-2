From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixosTests.gnome: add autologin delay to catch GDM failures"
Date: Thu, 20 Jan 2022 12:08:15 +0000
Message-ID: <155862.patch.e869dc0ce06f@nixpkgs.nixlore.dev>
In-Reply-To: <155862@nixpkgs.nixlore.dev>
References: <155862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155862/commits/e869dc0ce06f8835d1d407aa8ad2f201f80c1ab8
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gnome.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/gnome.nix b/nixos/tests/gnome.nix
index 4471126902a6..06f387ecad67 100644
--- a/nixos/tests/gnome.nix
+++ b/nixos/tests/gnome.nix
@@ -18,8 +18,6 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
           enable = true;
           user = "alice";
         };
-        # Catch GDM failures that don't happen with AutomaticLoginEnable, e.g. https://github.com/NixOS/nixpkgs/issues/149539
-        gdm.autoLogin.delay = 1;
       };
 
       services.xserver.desktopManager.gnome.enable = true;
