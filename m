From: "Robert Bartlensky" <robertb@hadean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackages: Fix postPatch phase.
Date: Fri, 05 Jun 2020 10:00:17 +0000
Message-ID: <89531.patch.3175169a63c4@nixpkgs.nixlore.dev>
In-Reply-To: <89531@nixpkgs.nixlore.dev>
References: <89531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89531/commits/3175169a63c40594fea8b8d49f477cbf4bab5952
X-GitHub-Login: rbartlensky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the user's postPatch is simply concatenated to
`buildRustPackage`'s postPatch, it can lead to an invalid command
being run unless the user's postPatch contains a `;`.
---
 pkgs/build-support/rust/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index a6b47930c274..792ea8b1594a 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -119,7 +119,8 @@ stdenv.mkDerivation (args // {
   # After unpacking and applying patches, check that the Cargo.lock matches our
   # src package. Note that we do this after the patchPhase, because the
   # patchPhase may create the Cargo.lock if upstream has not shipped one.
-  postPatch = (args.postPatch or "") + stdenv.lib.optionalString validateCargoDeps ''
+  postPatch = stdenv.lib.optionalString validateCargoDeps ''
+    ${args.postPatch or ""}
     cargoDepsLockfile=$NIX_BUILD_TOP/$cargoDepsCopy/Cargo.lock
     srcLockfile=$NIX_BUILD_TOP/$sourceRoot/Cargo.lock
 
