From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] release.nix: build Musl native bootstrap tools
Date: Fri, 22 Apr 2022 13:43:12 +0000
Message-ID: <169793.patch.4ad3bba84513@nixpkgs.nixlore.dev>
In-Reply-To: <169793@nixpkgs.nixlore.dev>
References: <169793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169793/commits/4ad3bba84513e4ce9e7cdcce0325003953003dad
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 9e9c84e57306..2b484a23a670 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -13,6 +13,7 @@
   # The platforms for which we build Nixpkgs.
 , supportedSystems ? [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ]
 , limitedSupportedSystems ? [ "i686-linux" ]
+, limitedSupportedExtraConfigs ? [ "aarch64-unknown-linux-musl" "x86_64-unknown-linux-musl" ]
   # Strip most of attributes when evaluating to spare memory usage
 , scrubJobs ? true
   # Attributes passed to nixpkgs. Don't build packages marked as unfree.
@@ -24,7 +25,8 @@ with import ./release-lib.nix { inherit supportedSystems scrubJobs nixpkgsArgs;
 let
 
   systemsWithAnySupport = supportedSystems ++ limitedSupportedSystems;
-  platformsWithAnySupport = map lib.systems.elaborate systemsWithAnySupport;
+  platformsWithAnySupport = map lib.systems.elaborate
+    (systemsWithAnySupport ++ limitedSupportedExtraConfigs);
 
   supportDarwin = lib.genAttrs [
     "x86_64"
