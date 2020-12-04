From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clucene_core_2: Make multi output
Date: Fri, 04 Dec 2020 13:03:02 +0000
Message-ID: <105875.patch.97f10da9e1de@nixpkgs.nixlore.dev>
In-Reply-To: <105875@nixpkgs.nixlore.dev>
References: <105875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105875/commits/97f10da9e1dea72eb6bd52da73b41aa6465a5187
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes header files from the run time closure of any dependants.
---
 pkgs/development/libraries/clucene-core/2.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/clucene-core/2.x.nix b/pkgs/development/libraries/clucene-core/2.x.nix
index 9c1f3c21cd27..cbecdb851c5f 100644
--- a/pkgs/development/libraries/clucene-core/2.x.nix
+++ b/pkgs/development/libraries/clucene-core/2.x.nix
@@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "1arffdwivig88kkx685pldr784njm0249k0rb1f1plwavlrw9zfx";
   };
 
+  outputs = [ "out" "dev" ];
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [ boost zlib ];
