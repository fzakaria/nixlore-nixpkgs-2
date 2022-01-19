From: "David Lewis" <davidalewis00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/autorandr: added new KillMode
Date: Wed, 19 Jan 2022 20:13:58 +0000
Message-ID: <155715.patch.9054207f4e3c@nixpkgs.nixlore.dev>
In-Reply-To: <155715@nixpkgs.nixlore.dev>
References: <155715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155715/commits/9054207f4e3c2975056be7253c0d09cfbc6241d8
X-GitHub-Login: IllustratedMan-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevents Udev Rule from killing processes started by autorandr
---
 nixos/modules/services/misc/autorandr.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
index 95cee5046e81..a65c5c9d11cf 100644
--- a/nixos/modules/services/misc/autorandr.nix
+++ b/nixos/modules/services/misc/autorandr.nix
@@ -43,6 +43,7 @@ in {
         ExecStart = "${pkgs.autorandr}/bin/autorandr --batch --change --default ${cfg.defaultTarget}";
         Type = "oneshot";
         RemainAfterExit = false;
+        KillMode = "process";
       };
     };
 
