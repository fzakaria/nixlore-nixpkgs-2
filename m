From: "HuangYi" <huang@crypto.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: install go.env in go_1_21
Date: Mon, 21 Aug 2023 03:22:05 +0000
Message-ID: <250472.patch.9ada82afb345@nixpkgs.nixlore.dev>
In-Reply-To: <250472@nixpkgs.nixlore.dev>
References: <250472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250472/commits/9ada82afb34560c9aeecf94ecd52d3c2f9e8378e
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix build error: "GOPROXY list is not the empty string, but contains no entries"

see: https://github.com/golang/go/issues/57179
---
 pkgs/development/compilers/go/1.21.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/go/1.21.nix b/pkgs/development/compilers/go/1.21.nix
index d565f1217029..c95211c6d9e3 100644
--- a/pkgs/development/compilers/go/1.21.nix
+++ b/pkgs/development/compilers/go/1.21.nix
@@ -157,7 +157,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     mkdir -p $GOROOT_FINAL
-    cp -a bin pkg src lib misc api doc $GOROOT_FINAL
+    cp -a bin pkg src lib misc api doc go.env $GOROOT_FINAL
     mkdir -p $out/bin
     ln -s $GOROOT_FINAL/bin/* $out/bin
     runHook postInstall
