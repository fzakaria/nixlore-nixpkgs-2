From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/33] lib.systems.parse: remove assertion now that gnu-config has bumped
Date: Wed, 31 May 2023 16:54:11 +0000
Message-ID: <235230.patch.9f2a61fcd7cd@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/9f2a61fcd7cd9cf4cbb66a67b2802e0fd7bb5f3e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 8f610d5cdcf9..5a059292b50b 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -452,11 +452,6 @@ rec {
       "javascript-unknown-ghcjs".  You tried to create
       "${cpu.name}-${vendor.name}-${kernel.name}-${abi.name}"
       '';
-    # The following assertions can (and must) be removed when our gnu-config is bumped to at least 2023-07-31
-    assert with components;                      vendor.name != "" && kernel.name == "none" && abi.name == "elf"
-      -> throw "two component *-*-none-elf triples are not allowed; please omit the vendor";
-    assert with components; cpu.name != "vc4" && vendor.name == "" && kernel.name == ""     && abi.name == "elf"
-      -> throw "two component *-elf triples are not allowed, except for vc4-elf";
     setType "system" components;
 
   mkSkeletonFromList = l: {
