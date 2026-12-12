From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] cvc3: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:30:24 +0000
Message-ID: <601557.patch.6e4398642c05@nixpkgs.nixlore.dev>
In-Reply-To: <601557@nixpkgs.nixlore.dev>
References: <601557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601557/commits/6e4398642c05a9477e006c2a5aaf0afaf379c729
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cv/cvc3/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cv/cvc3/package.nix b/pkgs/by-name/cv/cvc3/package.nix
index 65e174884043..4a3e0ece2e1a 100644
--- a/pkgs/by-name/cv/cvc3/package.nix
+++ b/pkgs/by-name/cv/cvc3/package.nix
@@ -22,13 +22,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1VsdYAbPusP21MCGlkVYkCw+0O+masSZz7IZPz7krPc=";
   };
 
-  buildInputs = [
-    gmp'
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
     flex
     bison
     perl
   ];
 
+  buildInputs = [ gmp' ];
+
   patches = [ ./cvc3-2.4.1-gccv6-fix.patch ];
 
   # fails to configure on darwin due to gmp not found
