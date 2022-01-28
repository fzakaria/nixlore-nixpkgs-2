From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mullvad: fix openvpn support
Date: Fri, 28 Jan 2022 23:47:58 +0000
Message-ID: <157207.patch.da486f7282f8@nixpkgs.nixlore.dev>
In-Reply-To: <157207@nixpkgs.nixlore.dev>
References: <157207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157207/commits/da486f7282f824daef22606326c7d08b819e6ed5
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also expose `libwg` through `passthru` in the same way as
`openvpn-wireguard`.
---
 .../networking/mullvad/mullvad.nix            | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/mullvad/mullvad.nix b/pkgs/applications/networking/mullvad/mullvad.nix
index 6fe37da270c7..801e8602cc95 100644
--- a/pkgs/applications/networking/mullvad/mullvad.nix
+++ b/pkgs/applications/networking/mullvad/mullvad.nix
@@ -11,6 +11,7 @@
 , libmnl
 , libwg
 , openvpn-mullvad
+, shadowsocks-rust
 }:
 let
   # result of running address_cache as of 02 Mar 2022
@@ -71,14 +72,17 @@ rustPlatform.buildRustPackage rec {
     # Put distributed assets in-place -- specifically, the
     # bootstrap-address-cache is necessary; otherwise, the user will have to run
     # the `address_cache` binary and move the contents into place at
-    # `/var/cache/mullvad-vpn/api-ip-address.txt` manually. `ca.crt` is
-    # necessary for OpenVPN tunnels to work.
-    # XXX: Use of OpenVPN requires their fork of OpenVPN, which can be found at
-    # https://github.com/mullvad/openvpn/tree/mullvad-patches/
+    # `/var/cache/mullvad-vpn/api-ip-address.txt` manually.
     ''
-      mkdir -p $out/share
-      ln -s ${bootstrap-address-cache} $out/share/api-ip-address.txt
-      cp dist-assets/ca.crt $out/share
+      mkdir -p $out/share/mullvad
+      ln -s ${bootstrap-address-cache} $out/share/mullvad/api-ip-address.txt
+    '' +
+    # Files necessary for OpenVPN tunnels to work.
+    ''
+      cp dist-assets/ca.crt $out/share/mullvad
+      ln -s ${openvpn-mullvad}/bin/openvpn $out/share/mullvad
+      ln -s ${shadowsocks-rust}/bin/sslocal $out/share/mullvad
+      ln -s $out/lib/libtalpid_openvpn_plugin.so $out/share/mullvad
     '' +
     # Set the directory where Mullvad will look for its resources by default to
     # `$out/share`, so that we can avoid putting the files in `$out/bin` --
@@ -89,7 +93,10 @@ rustPlatform.buildRustPackage rec {
         --set-default MULLVAD_RESOURCE_DIR "$out/share/mullvad"
     '';
 
-  passthru = { inherit openvpn-mullvad; };
+  passthru = {
+    inherit libwg;
+    inherit openvpn-mullvad;
+  };
 
   meta = with lib; {
     description = "Mullvad VPN command-line client tools";
