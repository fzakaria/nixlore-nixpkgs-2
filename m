From: "Gabriel Fontes" <eu@misterio.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: get system type from pkgs instance
Date: Tue, 26 Jul 2022 15:07:38 +0000
Message-ID: <182983.patch.20f9b28c349e@nixpkgs.nixlore.dev>
In-Reply-To: <182983@nixpkgs.nixlore.dev>
References: <182983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182983/commits/20f9b28c349ec81d33c9aafb30a86e0b15723c19
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids repetition when a flake `nixosSystem` caller is passing a
pkgs instance to the function.

For example, when passing `pkgs = nixpkgs.legacyPackages.x86_64-linux`
it should not be required to also pass `system = "x86_64-linux"`.
---
 nixos/lib/eval-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index 3b58ef297973..608deb7d7e70 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -10,7 +10,7 @@
 # types.submodule instead of using eval-config.nix
 evalConfigArgs@
 { # !!! system can be set modularly, would be nice to remove
-  system ? builtins.currentSystem
+  system ? pkgs.system or builtins.currentSystem
 , # !!! is this argument needed any more? The pkgs argument can
   # be set modularly anyway.
   pkgs ? null
