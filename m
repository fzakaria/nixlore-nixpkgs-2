From: "Tungsten842" <886724vf@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocsolver: build on big-parallel
Date: Wed, 24 May 2023 19:58:47 +0000
Message-ID: <233872.patch.07b01f20695c@nixpkgs.nixlore.dev>
In-Reply-To: <233872@nixpkgs.nixlore.dev>
References: <233872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233872/commits/07b01f20695c01aa4fe7c9aece5881d284dc5bf8
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/rocsolver/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/rocsolver/default.nix b/pkgs/development/libraries/rocsolver/default.nix
index f53727e38130..632e93fa6c0d 100644
--- a/pkgs/development/libraries/rocsolver/default.nix
+++ b/pkgs/development/libraries/rocsolver/default.nix
@@ -82,6 +82,8 @@ stdenv.mkDerivation (finalAttrs: {
     repo = finalAttrs.src.repo;
   };
 
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = with lib; {
     description = "ROCm LAPACK implementation";
     homepage = "https://github.com/ROCmSoftwarePlatform/rocSOLVER";
