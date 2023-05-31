From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/33] lib/systems: introduce tripleFromSystemLossy
Date: Wed, 31 May 2023 16:53:52 +0000
Message-ID: <235230.patch.c03ef39a1900@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/c03ef39a190071f85c1ea8cc4aac44f7aef0b8e8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately gnu-config triples are, in some rare cases, sensitive
to whether the vendor was specified as `unknown` or was omitted.  In
other words, there are situations where these are not handled
exactly the same way:

- `mips-linux-gnu`
- `mips-unknown-linux-gnu`

This commit introduces `lib.systems.tripleFromSystemLossy`, which
returns `"mips-unknown-linux-gnu"` for both of the platforms above.
This is almost always what you want to use.
---
 lib/systems/default.nix |  2 +-
 lib/systems/parse.nix   | 10 ++++++++++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 0d21175914a3..9894d2e570b4 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -52,7 +52,7 @@ rec {
       parsed = parse.mkSystemFromString (if args ? config then args.config else args.system);
       # Either of these can be losslessly-extracted from `parsed` iff parsing succeeds.
       system = parse.doubleFromSystem final.parsed;
-      config = parse.tripleFromSystem final.parsed;
+      config = parse.tripleFromSystemLossy final.parsed;
       # Determine whether we can execute binaries built for the provided platform.
       canExecute = platform:
         final.isAndroid == platform.isAndroid &&
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 617727e4bace..5e8ed1ac7d1d 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -503,6 +503,7 @@ rec {
     else if kernel.families ? darwin then "${cpu.name}-darwin"
     else "${cpu.name}-${kernelName kernel}";
 
+  # Convert a system into a string triple
   tripleFromSystem = { cpu, vendor, kernel, abi, ... } @ sys: assert isSystem sys; let
     optExecFormat =
       lib.optionalString (kernel.name == "netbsd" &&
@@ -517,6 +518,15 @@ rec {
         abi = abi.name;
       };
 
+  # Convert a system into a string triple, erasing the distinction
+  # between vendors."" and vendors.unknown -- i.e. `mips-linux-gnu`
+  # and `mips-unknown-linux-gnu` both become
+  # `"mips-unknown-linux-gnu"`.
+  tripleFromSystemLossy = { cpu, vendor, kernel, abi, ... } @ sys: assert isSystem sys;
+    tripleFromSystem (sys // lib.optionalAttrs (sys.vendor == vendors."") {
+      vendor = vendors.unknown;
+    });
+
   tripleFromSkeleton = { cpu, vendor, kernel, optExecFormat?"", abi }: let
     optAbi = lib.optionalString (abi != "unknown") "-${abi}";
     optVendor = lib.optionalString (vendor != "") "-${vendor}";
