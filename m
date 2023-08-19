From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] lib.systems: allow *-none-elf
Date: Sat, 19 Aug 2023 01:19:26 +0000
Message-ID: <250073.patch.0f9327456f9c@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/0f9327456f9c43f540d54b2fcfff75cc27ca6678
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 6ab47aefa00a..65fd38a10989 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -338,7 +338,7 @@ rec {
     eabihf       = { float = "hard"; kernels = builtins.attrNames kernels; };
 
     # Other architectures should use ELF in embedded situations.
-    elf          = { kernels = [ "" ]; };
+    elf          = { kernels = [ "none" "" ]; };
 
     androideabi  = { inherit (android) kernels; };
     android      = { kernels = [ "linux" ];
@@ -437,7 +437,11 @@ rec {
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
@@ -533,6 +537,7 @@ rec {
           else if isx86 parsed && isLinux parsed then vendors.pc
           else if ((abi=="eabi" || abi=="eabihf")) && !(isLinux parsed || isNetBSD parsed) then vendor_
           else if isx86 parsed then vendors.pc
+          else if isNone parsed && vendor_ == vendors."" && abi == "elf" then vendors.""
           else clobberedVendor;
 
       kernel = if hasPrefix "darwin" args.kernel      then getKernel "darwin"
