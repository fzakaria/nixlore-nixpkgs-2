From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flock: fix cross
Date: Fri, 15 Sep 2023 23:50:07 +0000
Message-ID: <255391.patch.947fc97a66de@nixpkgs.nixlore.dev>
In-Reply-To: <255391@nixpkgs.nixlore.dev>
References: <255391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255391/commits/947fc97a66deff5dfa9d0c8eb599863bac1307b4
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ronn` is used for man page generation at build time
---
 pkgs/development/tools/flock/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/flock/default.nix b/pkgs/development/tools/flock/default.nix
index c9c71a9f8592..d55c964d2fc4 100644
--- a/pkgs/development/tools/flock/default.nix
+++ b/pkgs/development/tools/flock/default.nix
@@ -11,8 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-cCpckORtogs6Nt7c5q2+z0acXAnALdLV6uzxa5ng3s4=";
   };
 
-  nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ ronn ];
+  nativeBuildInputs = [ autoreconfHook ronn ];
 
   patches = [
     (fetchpatch {
