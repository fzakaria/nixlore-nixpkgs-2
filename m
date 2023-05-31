From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/33] lib.systems: allow *-none-elf
Date: Wed, 31 May 2023 16:54:08 +0000
Message-ID: <235230.patch.494246cb831d@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/494246cb831d205773d28c93655d1b6112751446
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 40c70ac3d49b..c9764293b96b 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -347,7 +347,7 @@ rec {
     eabihf       = { float = "hard"; kernels = builtins.attrNames kernels; };
 
     # Other architectures should use ELF in embedded situations.
-    elf          = { kernels = [ "" ]; };
+    elf          = { kernels = [ "none" "" ]; };
 
     androideabi  = { inherit (android) kernels; };
     android      = { kernels = [ "linux" ];
@@ -446,7 +446,11 @@ rec {
       "javascript-unknown-ghcjs".  You tried to create
       "${cpu.name}-${vendor.name}-${kernel.name}-${abi.name}"
       '';
-
+    # The following assertions can (and must) be removed when our gnu-config is bumped to at least 2023-07-31
+    assert with components;                      vendor.name != "" && kernel.name == "none" && abi.name == "elf"
+      -> throw "two component *-*-none-elf triples are not allowed; please omit the vendor";
+    assert with components; cpu.name != "vc4" && vendor.name == "" && kernel.name == ""     && abi.name == "elf"
+      -> throw "two component *-elf triples are not allowed, except for vc4-elf";
     setType "system" components;
 
   mkSkeletonFromList = l: {
@@ -542,6 +546,7 @@ rec {
           else if isx86 parsed && isLinux parsed then vendors.pc
           else if ((abi=="eabi" || abi=="eabihf")) && !(isLinux parsed || isNetBSD parsed) then vendor_
           else if isx86 parsed then vendors.pc
+          else if isNone parsed && vendor_ == vendors."" && abi == "elf" then vendors.""
           else clobberedVendor;
 
       kernel = if hasPrefix "darwin" args.kernel      then getKernel "darwin"
