From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] Update pkgs/build-support/fetchurl/boot.nix
Date: Sun, 28 Aug 2022 09:29:57 +0000
Message-ID: <188587.patch.64dc3d007a3a@nixpkgs.nixlore.dev>
In-Reply-To: <188587@nixpkgs.nixlore.dev>
References: <188587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188587/commits/64dc3d007a3ae7c4fb86f44e615b83ef6750e58b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/build-support/fetchurl/boot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/boot.nix b/pkgs/build-support/fetchurl/boot.nix
index a70dbe4204c4..4853a20e34af 100644
--- a/pkgs/build-support/fetchurl/boot.nix
+++ b/pkgs/build-support/fetchurl/boot.nix
@@ -33,7 +33,7 @@ else stdenv.mkDerivation {
   srcs = [ ];
   unpackPhase = ''
     runHook preUnpack
-    cp '${fetchurl (args // { postFetch=null; hash=""; sha256=""; __impure=true; })}' $out
+    cp '${fetchurl (args // { postFetch = null; hash = ""; sha256 = ""; __impure=true; })}' $out
     chmod +w $out
     runHook postUnpack
   '';
