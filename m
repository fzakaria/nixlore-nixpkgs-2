From: "ogoid" <1449961+ogoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] improve cudnn fix
Date: Sat, 15 Jul 2023 21:33:27 +0000
Message-ID: <243729.patch.e1c91b230122@nixpkgs.nixlore.dev>
In-Reply-To: <243729@nixpkgs.nixlore.dev>
References: <243729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243729/commits/e1c91b230122dceca76e600aae5a97d2f590ebb2
X-GitHub-Login: ogoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Samuel Ainsworth <skainsworth@gmail.com>
---
 pkgs/development/libraries/science/math/cudnn/generic.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
index 99df51a59b20..dc9690cfc14e 100644
--- a/pkgs/development/libraries/science/math/cudnn/generic.nix
+++ b/pkgs/development/libraries/science/math/cudnn/generic.nix
@@ -94,8 +94,7 @@ in
     # Without --add-needed autoPatchelf forgets $ORIGIN on cuda>=8.0.5.
     postFixup = strings.optionalString (strings.versionAtLeast versionTriple "8.0.5") ''
       patchelf $out/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so
-      patchelf $out/lib/*.so --add-needed libcublas.so.11
-      patchelf $out/lib/*.so --add-needed libcublasLt.so.11
+    patchelf $out/lib/libcudnn_ops_infer.so --add-needed libcublas.so.11 --add-needed libcublasLt.so.11
     '';
 
     passthru = {
