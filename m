From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper-genconf: remove AVR cross-compiler dependency
Date: Tue, 22 Aug 2023 06:25:47 +0000
Message-ID: <250685.patch.22e5560c8e78@nixpkgs.nixlore.dev>
In-Reply-To: <250685@nixpkgs.nixlore.dev>
References: <250685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250685/commits/22e5560c8e789172ca7f78b1917c964e6cc0776c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/klipper-genconf.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/klipper/klipper-genconf.nix b/pkgs/servers/klipper/klipper-genconf.nix
index d810bccd4366d..293a8112007bf 100644
--- a/pkgs/servers/klipper/klipper-genconf.nix
+++ b/pkgs/servers/klipper/klipper-genconf.nix
@@ -2,12 +2,10 @@
 , klipper
 , python3
 , gnumake
-, pkgsCross
 }: writeShellApplication {
   name = "klipper-genconf";
   runtimeInputs = [
     python3
-    pkgsCross.avr.stdenv.cc
     gnumake
   ];
   text = ''
