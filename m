From: "Matias Scharager" <matias.scharager@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] patchPhase to postPatch
Date: Wed, 07 Sep 2022 20:22:33 +0000
Message-ID: <190186.patch.35ad7c82b2a4@nixpkgs.nixlore.dev>
In-Reply-To: <190186@nixpkgs.nixlore.dev>
References: <190186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190186/commits/35ad7c82b2a44dbaedf988ad5b33d548b314f8e1
X-GitHub-Login: pi314mm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/smlnj/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
index 32117e75b4d3..4072ff4e01fe 100644
--- a/pkgs/development/compilers/smlnj/default.nix
+++ b/pkgs/development/compilers/smlnj/default.nix
@@ -47,7 +47,7 @@ in stdenv.mkDerivation {
 
   inherit sources;
 
-  patchPhase = ''
+  postPatch = ''
     sed -i '/^PATH=/d' config/_arch-n-opsys base/runtime/config/gen-posix-names.sh
     echo SRCARCHIVEURL="file:/$TMP" > config/srcarchiveurl
     patch --verbose config/_heap2exec ${./heap2exec.diff}
