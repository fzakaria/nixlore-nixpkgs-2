From: "Josh Holland" <josh@inv.alid.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jujutsu: use default features
Date: Mon, 09 Oct 2023 22:00:18 +0000
Message-ID: <260088.patch.23e407572a80@nixpkgs.nixlore.dev>
In-Reply-To: <260088@nixpkgs.nixlore.dev>
References: <260088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260088/commits/23e407572a80d52053d5f9d4127b6b6138241a63
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 0.10.0, the watchman feature (which was previously enabled by
the "packaging" feature) is included by default.  That feature now
does nothing, and the `buildNoDefaultFeatures = true` now in fact
disables it.  Fixes #259950.
---
 pkgs/applications/version-management/jujutsu/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/applications/version-management/jujutsu/default.nix b/pkgs/applications/version-management/jujutsu/default.nix
index ed8e486681ec..c86cd6e6b303 100644
--- a/pkgs/applications/version-management/jujutsu/default.nix
+++ b/pkgs/applications/version-management/jujutsu/default.nix
@@ -31,13 +31,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-fs1cWhBFp2u3HiEx/mMnbwvgwKo97KmftA/sr4dGsiM=";
 
-  buildNoDefaultFeatures = true;
-  buildFeatures = [
-    # enable 'packaging' feature, which enables extra features such as support
-    # for watchman
-    "packaging"
-  ];
-
   cargoBuildFlags = [ "--bin" "jj" ]; # don't install the fake editors
   useNextest = true; # nextest is the upstream integration framework
   ZSTD_SYS_USE_PKG_CONFIG = "1";    # disable vendored zlib
