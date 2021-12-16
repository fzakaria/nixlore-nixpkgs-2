From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.gnome: add autologin delay to catch GDM failures
Date: Thu, 16 Dec 2021 15:39:03 +0000
Message-ID: <150980.patch.e9ebd5e90ed7@nixpkgs.nixlore.dev>
In-Reply-To: <150980@nixpkgs.nixlore.dev>
References: <150980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150980/commits/e9ebd5e90ed786599c9a8ddbf8b89ed23a688db6
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Catches failures like https://github.com/NixOS/nixpkgs/issues/149539
that don't happen with AutomaticLoginEnable.

We still have a 0-delay autologin test in gnome-xorg, in case there's
ever an issue that only arises with AutomaticLoginEnable.
---
 nixos/tests/gnome.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/gnome.nix b/nixos/tests/gnome.nix
index 06f387ecad67..4471126902a6 100644
--- a/nixos/tests/gnome.nix
+++ b/nixos/tests/gnome.nix
@@ -18,6 +18,8 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
           enable = true;
           user = "alice";
         };
+        # Catch GDM failures that don't happen with AutomaticLoginEnable, e.g. https://github.com/NixOS/nixpkgs/issues/149539
+        gdm.autoLogin.delay = 1;
       };
 
       services.xserver.desktopManager.gnome.enable = true;
