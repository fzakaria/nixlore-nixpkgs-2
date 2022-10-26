From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc: add code comment clarifying the meaning of legacyPackages
Date: Wed, 26 Oct 2022 18:04:43 +0000
Message-ID: <197951.patch.b27b3218ae45@nixpkgs.nixlore.dev>
In-Reply-To: <197951@nixpkgs.nixlore.dev>
References: <197951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197951/commits/b27b3218ae452b962f1f072ef3bc686ee64fdb57
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/flake.nix b/flake.nix
index 67ecfc6eb084..4c9ad799a003 100644
--- a/flake.nix
+++ b/flake.nix
@@ -45,6 +45,15 @@
         }).nixos.manual.x86_64-linux;
       };
 
+      # The "legacy" in `legacyPackages` doesn't imply that the packages exposed
+      # through this attribute are "legacy" packages. Instead, `legacyPackages`
+      # is used here as a substitute attribute name for `packages`. The problem
+      # with `packages` is that it makes operations like `nix flake show
+      # nixpkgs` unusably slow due to the sheer number of packages the Nix CLI
+      # needs to iterate through. But when the Nix CLI sees a `legacyPackages`
+      # attribute it displays `omitted` instead of iterating through all
+      # packages, which keeps `nix flake show` on Nixpkgs reasonably fast,
+      # though less information rich.
       legacyPackages = forAllSystems (system: import ./. { inherit system; });
 
       nixosModules = {
