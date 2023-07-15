From: "ogoid" <1449961+ogoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] patch all cudnn libraries to require libcublas
Date: Sat, 15 Jul 2023 21:33:26 +0000
Message-ID: <243729.patch.c519ceaa21fd@nixpkgs.nixlore.dev>
In-Reply-To: <243729@nixpkgs.nixlore.dev>
References: <243729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243729/commits/c519ceaa21fd2fb14557a7543e4884cd6ead8b94
X-GitHub-Login: ogoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

more libcudnn_*.so libraries may require libcublas.so
---
 pkgs/development/libraries/science/math/cudnn/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
index 42006e2f8d37..99df51a59b20 100644
--- a/pkgs/development/libraries/science/math/cudnn/generic.nix
+++ b/pkgs/development/libraries/science/math/cudnn/generic.nix
@@ -94,8 +94,8 @@ in
     # Without --add-needed autoPatchelf forgets $ORIGIN on cuda>=8.0.5.
     postFixup = strings.optionalString (strings.versionAtLeast versionTriple "8.0.5") ''
       patchelf $out/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so
-      patchelf $out/lib/libcudnn_ops_infer.so --add-needed libcublas.so.11
-      patchelf $out/lib/libcudnn_ops_infer.so --add-needed libcublasLt.so.11
+      patchelf $out/lib/*.so --add-needed libcublas.so.11
+      patchelf $out/lib/*.so --add-needed libcublasLt.so.11
     '';
 
     passthru = {
