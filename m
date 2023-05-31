From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/33] lib.systems: clean up abi defaulting
Date: Wed, 31 May 2023 16:54:07 +0000
Message-ID: <235230.patch.0e3ad85d19dd@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/0e3ad85d19ddf0e9ee933c2d325167e42dd3caee
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 4f160510a307..40c70ac3d49b 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -507,7 +507,7 @@ rec {
                          , vendor ? ""
                          , kernel
                          , # Also inferred below
-                           abi    ? assert false; null
+                           abi    ? null
                          } @ args: let
     getCpu    = name: cpuTypes.${name} or (throw "Unknown CPU type: ${name}");
     getVendor = name:  vendors.${name} or (throw "Unknown vendor: ${name}");
@@ -540,7 +540,7 @@ rec {
                   parsed.abi == abis.unknown then
                     vendors.apple    # nixpkgs-specific behavior
           else if isx86 parsed && isLinux parsed then vendors.pc
-          else if (args?abi && (args.abi=="eabi" || args.abi=="eabihf")) && !(isLinux parsed || isNetBSD parsed) then vendor_
+          else if ((abi=="eabi" || abi=="eabihf")) && !(isLinux parsed || isNetBSD parsed) then vendor_
           else if isx86 parsed then vendors.pc
           else clobberedVendor;
 
@@ -548,7 +548,7 @@ rec {
                else if hasPrefix "netbsd" args.kernel then getKernel "netbsd"
                else                                   getKernel (removeAbiSuffix args.kernel);
       abi =
-        /**/ if args ? abi       then getAbi args.abi
+        /**/ if abi != null      then getAbi abi
         else if isLinux parsed || isWindows parsed then
           if isAarch32 parsed then
             if parsed.vendor == vendors.apple then abis.gnu
