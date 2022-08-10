From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/klipper: add OOMScoreAdjust -999
Date: Wed, 10 Aug 2022 09:58:52 +0000
Message-ID: <185880.patch.4799cc1381a7@nixpkgs.nixlore.dev>
In-Reply-To: <185880@nixpkgs.nixlore.dev>
References: <185880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185880/commits/4799cc1381a7d81528b532da9c15b265f22545e6
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to make it unlikely that klipper gets killed by OOM killer.
---
 nixos/modules/services/misc/klipper.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index b34ca6f8c5d2..4c0b67a98caf 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -129,6 +129,7 @@ in
           RuntimeDirectory = "klipper";
           SupplementaryGroups = [ "dialout" ];
           WorkingDirectory = "${cfg.package}/lib";
+          OOMScoreAdjust = "-999";
         } // (if cfg.user != null then {
           Group = cfg.group;
           User = cfg.user;
