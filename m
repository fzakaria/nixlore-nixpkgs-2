From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/release.nix: Expose optionsDoc by overriding lib.hydraJob
Date: Tue, 28 Jun 2022 16:08:14 +0000
Message-ID: <179457.patch.df3373a98e1b@nixpkgs.nixlore.dev>
In-Reply-To: <179457@nixpkgs.nixlore.dev>
References: <179457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179457/commits/df3373a98e1bc095c67faab77861a843ae180673
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/default.nix | 1 +
 nixos/release.nix            | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 1cd769b6a544..8556e35e1597 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -182,6 +182,7 @@ in rec {
       nativeBuildInputs = [ buildPackages.libxml2.bin buildPackages.libxslt.bin ];
       meta.description = "The NixOS manual in HTML format";
       allowedReferences = ["out"];
+      passthru = { inherit optionsDoc; };
     }
     ''
       # Generate the HTML manual.
diff --git a/nixos/release.nix b/nixos/release.nix
index beafdf9ff5bc..c8b62e80cf93 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -1,9 +1,12 @@
-with import ../lib;
+let lib = import ../lib;
+in
+with lib;
 
 { nixpkgs ? { outPath = cleanSource ./..; revCount = 130979; shortRev = "gfedcba"; }
 , stableBranch ? false
 , supportedSystems ? [ "x86_64-linux" "aarch64-linux" ]
 , configuration ? {}
+, hydraJob ? lib.hydraJob
 }:
 
 with import ../pkgs/top-level/release-lib.nix { inherit supportedSystems; };
