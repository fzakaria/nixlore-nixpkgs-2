From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/27] lib.systems: clean up abi defaulting
Date: Sat, 19 Aug 2023 01:19:25 +0000
Message-ID: <250073.patch.0f2c681f728b@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/0f2c681f728b13b65d023dba1a7ff81b7bce32e7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 7640365ac432..6ab47aefa00a 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -498,7 +498,7 @@ rec {
                          , vendor ? ""
                          , kernel
                          , # Also inferred below
-                           abi    ? assert false; null
+                           abi    ? null
                          } @ args: let
     getCpu    = name: cpuTypes.${name} or (throw "Unknown CPU type: ${name}");
     getVendor = name:  vendors.${name} or (throw "Unknown vendor: ${name}");
@@ -531,7 +531,7 @@ rec {
                   parsed.abi == abis.unknown then
                     vendors.apple    # nixpkgs-specific behavior
           else if isx86 parsed && isLinux parsed then vendors.pc
-          else if (args?abi && (args.abi=="eabi" || args.abi=="eabihf")) && !(isLinux parsed || isNetBSD parsed) then vendor_
+          else if ((abi=="eabi" || abi=="eabihf")) && !(isLinux parsed || isNetBSD parsed) then vendor_
           else if isx86 parsed then vendors.pc
           else clobberedVendor;
 
@@ -539,7 +539,7 @@ rec {
                else if hasPrefix "netbsd" args.kernel then getKernel "netbsd"
                else                                   getKernel args.kernel;
       abi =
-        /**/ if args ? abi       then getAbi args.abi
+        /**/ if abi != null      then getAbi abi
         else if isLinux parsed || isWindows parsed then
           if isAarch32 parsed then
             if parsed.vendor == vendors.apple then abis.gnu
