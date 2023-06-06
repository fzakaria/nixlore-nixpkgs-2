From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kaldi: Remove openfst from inputs
Date: Tue, 06 Jun 2023 17:21:17 +0000
Message-ID: <236313.patch.e8588071cc29@nixpkgs.nixlore.dev>
In-Reply-To: <236313@nixpkgs.nixlore.dev>
References: <236313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236313/commits/e8588071cc2905a13c164292bd7e93ca29d1031c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is shadowed by fetchgit source and can only be used vendored.
---
 pkgs/tools/audio/kaldi/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/audio/kaldi/default.nix b/pkgs/tools/audio/kaldi/default.nix
index 6c67924f9eea..2196c4bcccb0 100644
--- a/pkgs/tools/audio/kaldi/default.nix
+++ b/pkgs/tools/audio/kaldi/default.nix
@@ -3,7 +3,6 @@
 , openblas
 , blas
 , lapack
-, openfst
 , icu
 , cmake
 , pkg-config
@@ -44,7 +43,6 @@ stdenv.mkDerivation {
 
   buildInputs = [
     openblas
-    openfst
     icu
   ] ++ lib.optionals stdenv.isDarwin [
     Accelerate
