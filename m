From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/systems/inspect.nix: Add riscv to isEfi
Date: Mon, 01 Aug 2022 09:09:07 +0000
Message-ID: <184521.patch.584cfd8caa39@nixpkgs.nixlore.dev>
In-Reply-To: <184521@nixpkgs.nixlore.dev>
References: <184521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184521/commits/584cfd8caa3927f8acdde9eaffbb3a21162bb4ec
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EFI boot on RISC-V is supported by GRUB and systemd-boot. Add them to
isEfi to reflect this fact.
---
 lib/systems/inspect.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index e5bd879e2c42..a4fc777c1256 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -68,7 +68,7 @@ rec {
     isUClibc       = with abis; map (a: { abi = a; }) [ uclibc uclibceabi uclibceabihf ];
 
     isEfi          = map (family: { cpu.family = family; })
-                       [ "x86" "arm" "aarch64" ];
+                       [ "x86" "arm" "aarch64" "riscv" ];
   };
 
   matchAnyAttrs = patterns:
