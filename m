From: "Aryeh Hillman" <aryeh.hillman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update wg-quick.nix
Date: Sun, 24 Sep 2023 06:45:35 +0000
Message-ID: <257029.patch.f8c521c4ea14@nixpkgs.nixlore.dev>
In-Reply-To: <257029@nixpkgs.nixlore.dev>
References: <257029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257029/commits/f8c521c4ea1490203bef256e1872c98292230e82
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update wg-quick.nix such that a search for `WireGuard` in the `NixOS Options` section of search.nixos.org brings up the convenient `networking.wg-quick.interfaces.wg0.configFile` option.
---
 nixos/modules/services/networking/wg-quick.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
index 34210580f538..68e0e06d0469 100644
--- a/nixos/modules/services/networking/wg-quick.nix
+++ b/nixos/modules/services/networking/wg-quick.nix
@@ -17,6 +17,8 @@ let
         type = with types; nullOr str;
         description = lib.mdDoc ''
           wg-quick .conf file, describing the interface.
+          Using this option can be a useful means of configuring WireGuard if
+          one has an existing .conf file.
           This overrides any other configuration interface configuration options.
           See wg-quick manpage for more details.
         '';
