From: "Miao, ZhiCheng" <zhicheng.miao@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra release jobs: add haskell-language-servers
Date: Sun, 18 Jun 2023 12:01:20 +0000
Message-ID: <238403.patch.3730c7b22a57@nixpkgs.nixlore.dev>
In-Reply-To: <238403@nixpkgs.nixlore.dev>
References: <238403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238403/commits/3730c7b22a57337a721e0ffde7f51c5768d32ac7
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 12a340446a5a..91deb6090371 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -212,6 +212,17 @@ let
     (mapTestOn ((packagePlatforms pkgs) // {
       haskell.compiler = packagePlatforms pkgs.haskell.compiler;
       haskellPackages = packagePlatforms pkgs.haskellPackages;
+      # Include the haskell-language-server builds for the latest GHCs
+      #
+      # Note:
+      #   - Haskell languages server (HLS) is a key development tool in the GHC ecosystem.
+      #   - It is tightly bundled with each release of the GHC, and it needs rebuilt for each GHC.
+      #   - Building HLS locally is time and memory consuming.
+      #   - Having them prebuilt as part of the release hydra job could produce a cached HLS for each GHC.
+      haskell-language-servers = packagePlatforms (builtins.foldl' (acc: v: acc // {
+        ${v} = pkgs.haskell.packages.${v}.haskell-language-server;
+      }) {} ["ghc92" "ghc94" "ghc96"]);
+
       idrisPackages = packagePlatforms pkgs.idrisPackages;
       agdaPackages = packagePlatforms pkgs.agdaPackages;
 
