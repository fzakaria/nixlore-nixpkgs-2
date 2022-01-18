From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.gnome: increase autologin delay
Date: Tue, 18 Jan 2022 23:06:00 +0000
Message-ID: <155543.patch.720a88b3b4d1@nixpkgs.nixlore.dev>
In-Reply-To: <155543@nixpkgs.nixlore.dev>
References: <155543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155543/commits/720a88b3b4d13537c5d975efc6fd8af33108c168
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Increase the autologin delay to 3 seconds in the hope to avoid some
failures, see https://github.com/NixOS/nixpkgs/pull/151105#issuecomment-1015900206
---
 nixos/tests/gnome.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/gnome.nix b/nixos/tests/gnome.nix
index 4471126902a6..5b6731491693 100644
--- a/nixos/tests/gnome.nix
+++ b/nixos/tests/gnome.nix
@@ -19,7 +19,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
           user = "alice";
         };
         # Catch GDM failures that don't happen with AutomaticLoginEnable, e.g. https://github.com/NixOS/nixpkgs/issues/149539
-        gdm.autoLogin.delay = 1;
+        gdm.autoLogin.delay = 3;
       };
 
       services.xserver.desktopManager.gnome.enable = true;
