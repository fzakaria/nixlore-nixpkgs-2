From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/tests/hardened.nix: get rid of `with lib;`
Date: Fri, 06 Jan 2023 15:34:06 +0000
Message-ID: <209325.patch.76adca594335@nixpkgs.nixlore.dev>
In-Reply-To: <209325@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325/commits/76adca594335bad38d2f31b7c407ccd3bebc94cd
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hardened.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/hardened.nix b/nixos/tests/hardened.nix
index ccb858168547..f54506224e51 100644
--- a/nixos/tests/hardened.nix
+++ b/nixos/tests/hardened.nix
@@ -6,7 +6,6 @@ import ./make-test-python.nix ({ pkgs, ... } : {
 
   nodes.machine =
     { lib, pkgs, config, ... }:
-    with lib;
     { users.users.alice = { isNormalUser = true; extraGroups = [ "proc" ]; };
       users.users.sybil = { isNormalUser = true; group = "wheel"; };
       imports = [ ../modules/profiles/hardened.nix ];
