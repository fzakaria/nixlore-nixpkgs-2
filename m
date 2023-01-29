From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.inspect.patterns.isEfi: remove "aarch64"
Date: Sun, 29 Jan 2023 16:31:23 +0000
Message-ID: <213398.patch.4f8a5065d73e@nixpkgs.nixlore.dev>
In-Reply-To: <213398@nixpkgs.nixlore.dev>
References: <213398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213398/commits/4f8a5065d73e7e9e5b5a0db922b99813f9c0c773
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no "aarch64" CPU family — it counts as "arm", as can be seen
from the definition of isAarch64 above.

Checked that stdenv.hostPlatform.isEfi is still true on aarch64-linux.
---
 lib/systems/inspect.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index a5fed5acf2c5..b40a82b3321e 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -82,7 +82,7 @@ rec {
     isUClibc       = with abis; map (a: { abi = a; }) [ uclibc uclibceabi uclibceabihf ];
 
     isEfi          = map (family: { cpu.family = family; })
-                       [ "x86" "arm" "aarch64" "riscv" ];
+                       [ "x86" "arm" "riscv" ];
   };
 
   matchAnyAttrs = patterns:
