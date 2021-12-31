From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libvirtd: add ${cfg.qemu.package}/libexec to PATH
Date: Fri, 31 Dec 2021 23:00:31 +0000
Message-ID: <153007.patch.75db5571ec65@nixpkgs.nixlore.dev>
In-Reply-To: <153007@nixpkgs.nixlore.dev>
References: <153007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153007/commits/75db5571ec65c21b0bf6166ce3178c300f609293
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #113172. This is needed to get libvirt to find the virtiofsd
binary through PATH, working around systemPackages only adding things in
/bin to PATH.
---
 nixos/modules/virtualisation/libvirtd.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index ab87394a30ee..d87785b8f6a5 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -253,7 +253,9 @@ in
         (e:
           "allow ${e}")
         cfg.allowedBridges;
-      systemPackages = with pkgs; [ libressl.nc iptables cfg.package cfg.qemu.package ];
+      systemPackages =
+        let relocatedQemu = pkgs.linkFarm "relocated-qemu" [{ name = "bin"; path = "${cfg.qemu.package}/libexec"; }];
+        in with pkgs; [ libressl.nc iptables cfg.package cfg.qemu.package relocatedQemu ];
       etc.ethertypes.source = "${pkgs.iptables}/etc/ethertypes";
     };
 
