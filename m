From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mullvad: make openvpn support optional
Date: Sat, 25 Feb 2023 22:30:13 +0000
Message-ID: <218337.patch.a1588e6ee18c@nixpkgs.nixlore.dev>
In-Reply-To: <218337@nixpkgs.nixlore.dev>
References: <218337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218337/commits/a1588e6ee18c2a2f43827238001400e99309be2e
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabled by default to not break anybody who depends on it, but I don't
and I would like to disable it.
---
 pkgs/applications/networking/mullvad/mullvad.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mullvad/mullvad.nix b/pkgs/applications/networking/mullvad/mullvad.nix
index e65de1334df2..0d62c3c7ce96 100644
--- a/pkgs/applications/networking/mullvad/mullvad.nix
+++ b/pkgs/applications/networking/mullvad/mullvad.nix
@@ -12,6 +12,7 @@
 , libnftnl
 , libmnl
 , libwg
+, enableOpenvpn ? true
 , openvpn-mullvad
 , shadowsocks-rust
 }:
@@ -67,7 +68,7 @@ rustPlatform.buildRustPackage rec {
       done
     '' +
     # Files necessary for OpenVPN tunnels to work.
-    ''
+    lib.optionalString enableOpenvpn ''
       mkdir -p $out/share/mullvad
       cp dist-assets/ca.crt $out/share/mullvad
       ln -s ${openvpn-mullvad}/bin/openvpn $out/share/mullvad
