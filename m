From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/no-x-libs: fix gobject-introspection when cross-compiling
Date: Sat, 23 Jul 2022 03:46:58 +0000
Message-ID: <182533.patch.eb7bf8c6a00c@nixpkgs.nixlore.dev>
In-Reply-To: <182533@nixpkgs.nixlore.dev>
References: <182533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182533/commits/eb7bf8c6a00cab675ef901bcdf0cf89f05d20dda
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gobject-introspection now has a wrapper derivation when cross-compiling, which
doesn't accept an x11Support argument. Instead, we should override
gobject-introspection-unwrapped, which works for both cross and native builds.
---
 nixos/modules/config/no-x-libs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
index 14fe180d0bc5..e9ef05102ea8 100644
--- a/nixos/modules/config/no-x-libs.nix
+++ b/nixos/modules/config/no-x-libs.nix
@@ -37,7 +37,7 @@ with lib;
       networkmanager-openvpn = super.networkmanager-openvpn.override { withGnome = false; };
       networkmanager-sstp = super.networkmanager-vpnc.override { withGnome = false; };
       networkmanager-vpnc = super.networkmanager-vpnc.override { withGnome = false; };
-      gobject-introspection = super.gobject-introspection.override { x11Support = false; };
+      gobject-introspection-unwrapped = super.gobject-introspection-unwrapped.override { x11Support = false; };
       qemu = super.qemu.override { gtkSupport = false; spiceSupport = false; sdlSupport = false; };
     }));
   };
