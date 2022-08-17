From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelf: drop patch due to version bump
Date: Wed, 17 Aug 2022 08:43:21 +0000
Message-ID: <187081.patch.f3b982df76b3@nixpkgs.nixlore.dev>
In-Reply-To: <187081@nixpkgs.nixlore.dev>
References: <187081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187081/commits/f3b982df76b368a5ad5f2bec4f0fb789e2f767d9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/patchelf/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index 7ce8b93e613e..66ac8c66096d 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -16,15 +16,6 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
-  patches =
-    # This patch fixes a MIPS-specific bug in patchelf; we want Hydra
-    # to generate a bootstrap-files tarball for MIPS that includes
-    # this fix.  The patches below can be dropped on the next version bump.
-    lib.optionals stdenv.targetPlatform.isMips [
-      # https://github.com/NixOS/patchelf/pull/380
-      ./patches/380.patch
-    ];
-
   setupHook = [ ./setup-hook.sh ];
 
   enableParallelBuilding = true;
