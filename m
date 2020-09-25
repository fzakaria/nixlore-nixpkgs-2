From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aragorn: fix build on darwin
Date: Fri, 25 Sep 2020 19:17:31 +0000
Message-ID: <98783.patch.3345d53f6f3a@nixpkgs.nixlore.dev>
In-Reply-To: <98783@nixpkgs.nixlore.dev>
References: <98783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98783/commits/3345d53f6f3a7aa2f8b5ef43a7776ae17fe9e88e
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use environment-specified $CC for C compiler

(cherry picked from commit 6cc2d3e6f267ccc7c1a51a6ef3c63dc95f9482ce)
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
