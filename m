From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aragorn: fix build on darwin
Date: Thu, 24 Sep 2020 03:51:11 +0000
Message-ID: <98614.patch.6cc2d3e6f267@nixpkgs.nixlore.dev>
In-Reply-To: <98614@nixpkgs.nixlore.dev>
References: <98614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98614/commits/6cc2d3e6f267ccc7c1a51a6ef3c63dc95f9482ce
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use environment-specified $CC for C compiler
---
 pkgs/applications/science/biology/aragorn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/aragorn/default.nix b/pkgs/applications/science/biology/aragorn/default.nix
index 956e4d884531..168bd5c6aa68 100644
--- a/pkgs/applications/science/biology/aragorn/default.nix
+++ b/pkgs/applications/science/biology/aragorn/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   };
 
   buildPhase = ''
-    gcc -O3 -ffast-math -finline-functions -o aragorn aragorn${version}.c
+    $CC -O3 -ffast-math -finline-functions -o aragorn aragorn${version}.c
   '';
 
   installPhase = ''
