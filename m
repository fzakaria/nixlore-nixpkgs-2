From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] nixos/networkd: update Netdev peerConfig Option Check for systemd v249
Date: Mon, 10 Jan 2022 00:05:20 +0000
Message-ID: <154207.patch.43126f9cf462@nixpkgs.nixlore.dev>
In-Reply-To: <154207@nixpkgs.nixlore.dev>
References: <154207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154207/commits/43126f9cf4629b4b017e42dcd2852f20b466dd7f
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index e592cc01a3a8..eed62ce39a4f 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -482,6 +482,7 @@ let
           "Name"
           "MACAddress"
         ])
+        (assertHasField "Name")
         (assertMacAddress "MACAddress")
       ];
 
