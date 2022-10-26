From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: use evaluating instead of iterating
Date: Wed, 26 Oct 2022 18:04:44 +0000
Message-ID: <197951.patch.1ce3a00b0515@nixpkgs.nixlore.dev>
In-Reply-To: <197951@nixpkgs.nixlore.dev>
References: <197951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197951/commits/1ce3a00b0515a83c2fe717f793803c6be1c3e811
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/flake.nix b/flake.nix
index 4c9ad799a003..f9a23c531efe 100644
--- a/flake.nix
+++ b/flake.nix
@@ -50,10 +50,10 @@
       # is used here as a substitute attribute name for `packages`. The problem
       # with `packages` is that it makes operations like `nix flake show
       # nixpkgs` unusably slow due to the sheer number of packages the Nix CLI
-      # needs to iterate through. But when the Nix CLI sees a `legacyPackages`
-      # attribute it displays `omitted` instead of iterating through all
-      # packages, which keeps `nix flake show` on Nixpkgs reasonably fast,
-      # though less information rich.
+      # needs to evaluate. But when the Nix CLI sees a `legacyPackages`
+      # attribute it displays `omitted` instead of evaluating all packages,
+      # which keeps `nix flake show` on Nixpkgs reasonably fast, though less
+      # information rich.
       legacyPackages = forAllSystems (system: import ./. { inherit system; });
 
       nixosModules = {
