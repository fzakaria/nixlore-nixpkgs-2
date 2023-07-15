From: "ogoid" <1449961+ogoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cudaPackages.cudnn: fix missing libcublas paths
Date: Sat, 15 Jul 2023 21:33:25 +0000
Message-ID: <243729.patch.504676a454d0@nixpkgs.nixlore.dev>
In-Reply-To: <243729@nixpkgs.nixlore.dev>
References: <243729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243729/commits/504676a454d06bdd60003f4f7c009ae14a43e829
X-GitHub-Login: ogoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds missing paths to libculas, fixes #236070
---
 pkgs/development/libraries/science/math/cudnn/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
index cdfa924b2242..42006e2f8d37 100644
--- a/pkgs/development/libraries/science/math/cudnn/generic.nix
+++ b/pkgs/development/libraries/science/math/cudnn/generic.nix
@@ -94,6 +94,8 @@ in
     # Without --add-needed autoPatchelf forgets $ORIGIN on cuda>=8.0.5.
     postFixup = strings.optionalString (strings.versionAtLeast versionTriple "8.0.5") ''
       patchelf $out/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so
+      patchelf $out/lib/libcudnn_ops_infer.so --add-needed libcublas.so.11
+      patchelf $out/lib/libcudnn_ops_infer.so --add-needed libcublasLt.so.11
     '';
 
     passthru = {
