From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/system76: fix evaluation
Date: Sat, 26 Jun 2021 13:18:03 +0000
Message-ID: <128198.patch.07cd950ab1a4@nixpkgs.nixlore.dev>
In-Reply-To: <128198@nixpkgs.nixlore.dev>
References: <128198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128198/commits/07cd950ab1a4280607a4ab3366698c578b9a038e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/system-76.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/system-76.nix b/nixos/modules/hardware/system-76.nix
index 3a50c5aa0f0c..d4896541dbae 100644
--- a/nixos/modules/hardware/system-76.nix
+++ b/nixos/modules/hardware/system-76.nix
@@ -35,7 +35,7 @@ let
     };
   };
 
-  power-pkg = pkgs.system76-power;
+  power-pkg = config.boot.kernelPackages.system76-power;
   powerConfig = mkIf cfg.power-daemon.enable {
     # Make system76-power usable by root from the command line.
     environment.systemPackages = [ power-pkg ];
