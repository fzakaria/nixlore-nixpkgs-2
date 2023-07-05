From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] codon: 0.16.1 -> 0.16.3
Date: Wed, 05 Jul 2023 17:34:21 +0000
Message-ID: <241723.patch.00cb7fe4b69d@nixpkgs.nixlore.dev>
In-Reply-To: <241723@nixpkgs.nixlore.dev>
References: <241723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241723/commits/00cb7fe4b69dcc89ece3a7fd4bbcbaed859fd740
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/codon/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/codon/default.nix b/pkgs/development/compilers/codon/default.nix
index 852dcad483c8..3a367586d6a6 100644
--- a/pkgs/development/compilers/codon/default.nix
+++ b/pkgs/development/compilers/codon/default.nix
@@ -15,13 +15,13 @@
 }:
 
 let
-  version = "0.16.1";
+  version = "0.16.3";
 
   src = fetchFromGitHub {
     owner = "exaloop";
     repo = "codon";
     rev = "v${version}";
-    hash = "sha256-s2GqiFcekXRts8BU5CSmTrkFZ9xLqq4A5MybhB1o1Gg=";
+    hash = "sha256-cfdb/DxrLS3F4MK31l/17j/R6IWlh85blWEsLDqDCDI=";
   };
 
   depsDir = "deps";
@@ -55,7 +55,7 @@ let
   };
 
   codon-deps = stdenv.mkDerivation {
-    name = "codon-deps-${version}.tar.gz";
+    name = "codon-deps.tar.gz";
 
     inherit src;
 
@@ -92,8 +92,6 @@ let
         "sha256-KfemYV42xBAhsPbwTkzdc3GxCVHiWRbyUZORPWxx4vg="
       else
         "sha256-a1zGSpbMjfQBrcgW/aiIdKX8+uI3p/S9pgZjHe2HtWs=";
-
-    outputHashAlgo = "sha256";
   };
 in
 stdenv.mkDerivation {
