From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.pytorch: add libcupti for kineto profiler gpu support
Date: Fri, 15 Apr 2022 03:02:55 +0000
Message-ID: <168745.patch.b381d408adb1@nixpkgs.nixlore.dev>
In-Reply-To: <168745@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745/commits/b381d408adb1507580920c00424ceedb73591089
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytorch/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
index db5557c4c678..a9f040016b1a 100644
--- a/pkgs/development/python-modules/pytorch/default.nix
+++ b/pkgs/development/python-modules/pytorch/default.nix
@@ -54,7 +54,7 @@ let
   inherit (cudaPackages.cudatoolkit) cc;
 
   cudatoolkit_joined = symlinkJoin {
-    name = "cudatoolkit-root-${cudaPackages.cudaVersion}";
+    name = "cuda-redist-${cudaPackages.cudaVersion}";
 
     # The list of required cuda redist packages can be found e.g.
     # at https://github.com/pytorch/pytorch/blob/b09769992f83f94150eaef2ab9d03c37b36da159/cmake/Summary.cmake#L85
@@ -74,6 +74,7 @@ let
       libcusolver
       libcusparse
       libcurand
+      cuda_cupti
       (lib.getDev nccl)
       nccl
     ];
