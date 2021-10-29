From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.systems.flakeExposed: Rely on lib.systems.supported
Date: Fri, 29 Oct 2021 20:07:37 +0000
Message-ID: <143732.patch.7dc91750cc8b@nixpkgs.nixlore.dev>
In-Reply-To: <143732@nixpkgs.nixlore.dev>
References: <143732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143732/commits/7dc91750cc8bdc4a638ccb59ccc99848326d5d8d
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.systems.supported` is intended to be the authoritative source on
what support tier platforms belong to. By getting the platforms built by
Hydra from there we make explicit which platforms are currently not
supported according to their tier and should either be taken care of or
reassigned to a different tier.

`x86_64-unknown-linux-musl` is listed in RFC #46 as a tier 3 platform
but is not currently built by Hydra for example. And many platforms
originally proposed as tier 7 are in fact built by Hydra and at least
some of them should be considered for promotion.
---
 lib/systems/default.nix       |  2 +-
 lib/systems/flake-systems.nix | 48 ++++++++++++++++++++---------------
 2 files changed, 28 insertions(+), 22 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index ada997306477..da1fa808a6f9 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -33,7 +33,7 @@ rec {
 
      **Warning**: This attribute is considered experimental and is subject to change.
   */
-  flakeExposed = import ./flake-systems.nix { };
+  flakeExposed = import ./flake-systems.nix { inherit lib; };
 
   # Elaborate a `localSystem` or `crossSystem` so that it contains everything
   # necessary.
diff --git a/lib/systems/flake-systems.nix b/lib/systems/flake-systems.nix
index b1988c6a4fbb..ab1481fb6bd0 100644
--- a/lib/systems/flake-systems.nix
+++ b/lib/systems/flake-systems.nix
@@ -4,26 +4,32 @@
 # reasonably well are included.
 #
 # [RFC 46]: https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md
-{ }:
+{ lib }:
 
-[
-  # Tier 1
-  "x86_64-linux"
-  # Tier 2
-  "aarch64-linux"
-  "x86_64-darwin"
-  # Tier 3
-  "armv6l-linux"
-  "armv7l-linux"
-  "i686-linux"
-  "mipsel-linux"
+let
+  inherit (builtins) filter;
+  inherit (lib.lists) any;
+  inherit (lib.systems) elaborate;
+  inherit (lib.systems.supported) Tier1 Tier2 Tier3 Tier7;
 
-  # Other platforms with sufficient support in stdenv which is not formally
-  # mandated by their platform tier.
-  "aarch64-darwin"
-  "armv5tel-linux"
-  "powerpc64le-linux"
-  "riscv64-linux"
-
-  # "x86_64-freebsd" is excluded because it is mostly broken
-]
+  anyOf = includes: filter (s: any (include: s == include) includes);
+  getDoubles = map (s: (elaborate s).system);
+in
+getDoubles
+  (  Tier1
+  ++ Tier2
+  )
+++ anyOf [ "armv6l-linux"
+           "armv7l-linux"
+           "i686-linux"
+           "mipsel-linux"
+         ]
+         (getDoubles Tier3)
+# Other platforms with sufficient support in stdenv which is not formally
+# mandated by their platform tier.
+++ anyOf [ "aarch64-darwin"
+           "armv5tel-linux"
+           "powerpc64-linux"
+           "riscv64-linux"
+         ]
+         (getDoubles Tier7)
