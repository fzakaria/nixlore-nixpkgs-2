From: "Simon Weber" <sweber2342@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] zigbee2mqtt: remove upgrade warning
Date: Sun, 05 Dec 2021 18:02:04 +0000
Message-ID: <148752.patch.f277b0945ea9@nixpkgs.nixlore.dev>
In-Reply-To: <148752@nixpkgs.nixlore.dev>
References: <148752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148752/commits/f277b0945ea9c7759d222148e360532d253d2d46
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem, which caused the large derivation size was fixed
https://github.com/NixOS/nixpkgs/pull/142319
---
 pkgs/servers/zigbee2mqtt/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/zigbee2mqtt/default.nix b/pkgs/servers/zigbee2mqtt/default.nix
index 33c7afb01971..379b5368a642 100644
--- a/pkgs/servers/zigbee2mqtt/default.nix
+++ b/pkgs/servers/zigbee2mqtt/default.nix
@@ -3,8 +3,6 @@ let
   package = (import ./node.nix { inherit pkgs; inherit (stdenv.hostPlatform) system; }).package;
 in
 package.override rec {
-  # don't upgrade! Newer versions cause stack overflows and fail trunk-combined
-  # see https://github.com/NixOS/nixpkgs/pull/118400
   version = "1.22.1";
   reconstructLock = true;
 
