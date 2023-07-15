From: "ogoid" <1449961+ogoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix libcudnn also on cuda12
Date: Sat, 15 Jul 2023 21:33:28 +0000
Message-ID: <243729.patch.9325a80a11ed@nixpkgs.nixlore.dev>
In-Reply-To: <243729@nixpkgs.nixlore.dev>
References: <243729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243729/commits/9325a80a11ed2bffa693d36e79112072769acdf4
X-GitHub-Login: ogoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Samuel Ainsworth <skainsworth@gmail.com>
---
 pkgs/development/libraries/science/math/cudnn/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
index dc9690cfc14e..e0a6ffd9d547 100644
--- a/pkgs/development/libraries/science/math/cudnn/generic.nix
+++ b/pkgs/development/libraries/science/math/cudnn/generic.nix
@@ -94,7 +94,7 @@ in
     # Without --add-needed autoPatchelf forgets $ORIGIN on cuda>=8.0.5.
     postFixup = strings.optionalString (strings.versionAtLeast versionTriple "8.0.5") ''
       patchelf $out/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so
-    patchelf $out/lib/libcudnn_ops_infer.so --add-needed libcublas.so.11 --add-needed libcublasLt.so.11
+      patchelf $out/lib/libcudnn_ops_infer.so --add-needed libcublas.so --add-needed libcublasLt.so
     '';
 
     passthru = {
