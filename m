From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] Moved openvpn linking to package instead of module
Date: Fri, 30 Jul 2021 15:25:58 +0000
Message-ID: <132082.patch.40bfe7663816@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082/commits/40bfe7663816f0ea26c943e3e2d53157ea8b6bc1
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nordvpn.nix | 4 +---
 pkgs/tools/networking/nordvpn/default.nix     | 5 ++++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index 88a1f640f7a0..4f58a9289b3b 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -27,10 +27,8 @@ in {
       ];
 
       # NOTE: the preStart process is needed to provide RSA key and server list for the nordvpn daemon
-      # NOTE: and the openvpn copying is due to the openvpn that come with the package is using /sbin/ip which doesn't exist in nixos
       preStart = ''
-        cp -r ${package}/var/lib/nordvpn/* /var/lib/nordvpn/
-        cp ${pkgs.openvpn}/bin/openvpn /var/lib/nordvpn/openvpn
+        ${pkgs.xorg.lndir}/bin/lndir ${cfg.package}/var/lib/nordvpn /var/lib/nordvpn
       '';
 
       serviceConfig = {
diff --git a/pkgs/tools/networking/nordvpn/default.nix b/pkgs/tools/networking/nordvpn/default.nix
index d33703acf908..735ddb3b6385 100644
--- a/pkgs/tools/networking/nordvpn/default.nix
+++ b/pkgs/tools/networking/nordvpn/default.nix
@@ -22,7 +22,10 @@ in stdenv.mkDerivation {
     sed -i 's;ExecStart=.*;;g' unpacked/usr/lib/systemd/system/nordvpnd.service
     cp -r unpacked/* $out/
     mv $out/usr/* $out/
-    cp $out/sbin/* $out/bin/
+    mv $out/sbin/nordvpnd $out/bin/
+    rm -r $out/sbin
+    rm $out/var/lib/nordvpn/openvpn
+    ln -s ${pkgs.openvpn}/bin/openvpn $out/var/lib/nordvpn/openvpn
   '';
 
   meta = with lib; {
