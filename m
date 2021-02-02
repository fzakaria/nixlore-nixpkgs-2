From: =?utf-8?b?TmV0aXggKEVzcGluZXQgRnJhbmPMp29pcyk=?= <dev.espinetfrancois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openvswitch: make ipsectools conditionnal
Date: Tue, 02 Feb 2021 08:55:20 +0000
Message-ID: <111636.patch.449dd4ef38b9@nixpkgs.nixlore.dev>
In-Reply-To: <111636@nixpkgs.nixlore.dev>
References: <111636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111636/commits/449dd4ef38b9736ee849d1abcdad18bd87ed5f35
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting from 20.09, the ipsectools package is no longer in cache.
It is only required along openvswitch when the old version (which
integrates with ipsec) is used. This pull ipsectools only if we are
in this case.
---
 nixos/modules/virtualisation/openvswitch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/openvswitch.nix b/nixos/modules/virtualisation/openvswitch.nix
index c6a3ceddc3e0..12aecc7324b9 100644
--- a/nixos/modules/virtualisation/openvswitch.nix
+++ b/nixos/modules/virtualisation/openvswitch.nix
@@ -67,7 +67,7 @@ in {
 
   in (mkMerge [{
 
-    environment.systemPackages = [ cfg.package pkgs.ipsecTools ];
+    environment.systemPackages = [ cfg.package (mkIf (cfg.ipsec && (versionOlder cfg.package.version "2.6.0")) pkgs.ipsecTools) ];
 
     boot.kernelModules = [ "tun" "openvswitch" ];
 
