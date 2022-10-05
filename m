From: "Nick Bathum" <nickbathum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vmware-guest: refactor platform restriction
Date: Wed, 05 Oct 2022 17:00:54 +0000
Message-ID: <194621.patch.5b1af4a24015@nixpkgs.nixlore.dev>
In-Reply-To: <194621@nixpkgs.nixlore.dev>
References: <194621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194621/commits/5b1af4a24015387e0013ec4539d976e2b6b4ee9a
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow headless aarch64 guests.

It seems xf86inputvmmouse does not build on aarch64-linux. That package is
used only with graphical configurations (i.e. when headless is `false`).
---
 nixos/modules/virtualisation/vmware-guest.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
index 3b4d484fc8b9..3012a48d1496 100644
--- a/nixos/modules/virtualisation/vmware-guest.nix
+++ b/nixos/modules/virtualisation/vmware-guest.nix
@@ -23,7 +23,7 @@ in
 
   config = mkIf cfg.enable {
     assertions = [ {
-      assertion = pkgs.stdenv.hostPlatform.isx86;
+      assertion = pkgs.stdenv.hostPlatform.isx86 || (pkgs.stdenv.hostPlatform.isAarch64 && !cfg.headless);
       message = "VMWare guest is not currently supported on ${pkgs.stdenv.hostPlatform.system}";
     } ];
 
