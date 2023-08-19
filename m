From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] lib/systems: introduce tripleFromSystemLossy
Date: Sat, 19 Aug 2023 01:19:10 +0000
Message-ID: <250073.patch.fbd219551755@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/fbd2195517555034f35f360a862440843c35fb86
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
index 40a2c88f32b8..6214d2de98ec 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -48,7 +48,7 @@ rec {
       parsed = parse.mkSystemFromString (if args ? config then args.config else args.system);
       # Either of these can be losslessly-extracted from `parsed` iff parsing succeeds.
       system = parse.doubleFromSystem final.parsed;
-      config = parse.tripleFromSystem final.parsed;
+      config = parse.tripleFromSystemLossy final.parsed;
       # Determine whether we can execute binaries built for the provided platform.
       canExecute = platform:
         final.isAndroid == platform.isAndroid &&
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 2eeb80c6d91b..8a8dd3fb4eeb 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -494,6 +494,7 @@ rec {
     else if kernel.families ? darwin then "${cpu.name}-darwin"
     else "${cpu.name}-${kernelName kernel}";
 
+  # Convert a system into a string triple
   tripleFromSystem = { cpu, vendor, kernel, abi, ... } @ sys: assert isSystem sys; let
     optExecFormat =
       lib.optionalString (kernel.name == "netbsd" &&
@@ -508,6 +509,15 @@ rec {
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
