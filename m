From: "Timothy DeHerrera" <tim.deh@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-option: remove if `nix.package` is unstable
Date: Tue, 29 Jun 2021 17:26:04 +0000
Message-ID: <128643.patch.94ba2d0fd4be@nixpkgs.nixlore.dev>
In-Reply-To: <128643@nixpkgs.nixlore.dev>
References: <128643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128643/commits/94ba2d0fd4be02b5ecc85bf2e26885a4f303136e
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was done in a0a61c3e34873d02034cb804975ad2981328b5b4, but users
typically install `nixUnstable` via `nix.package`, not by overlaying
`pkgs.nix` directly.
---
 nixos/modules/installer/tools/tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index cb2dbf6c8591..1dc0578daca6 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -40,7 +40,7 @@ let
   };
 
   nixos-option =
-    if lib.versionAtLeast (lib.getVersion pkgs.nix) "2.4pre"
+    if lib.versionAtLeast (lib.getVersion config.nix.package) "2.4pre"
     then null
     else pkgs.callPackage ./nixos-option { };
 
