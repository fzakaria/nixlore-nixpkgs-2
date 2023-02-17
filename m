From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "tbb: split output"
Date: Fri, 17 Feb 2023 18:49:53 +0000
Message-ID: <216842.patch.358c286d4cad@nixpkgs.nixlore.dev>
In-Reply-To: <216842@nixpkgs.nixlore.dev>
References: <216842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216842/commits/358c286d4cadc093b85853da9d457b35bf20d5f4
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f386825fa23a7b1e67e0c93e82bcbd318da03c86.

broke various cmake builds

embree openimagedenoise
---
 pkgs/development/libraries/tbb/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
index ec22952cc42b..50e8f1feb26c 100644
--- a/pkgs/development/libraries/tbb/default.nix
+++ b/pkgs/development/libraries/tbb/default.nix
@@ -9,8 +9,6 @@ stdenv.mkDerivation rec {
   pname = "tbb";
   version = "2020.3";
 
-  outputs = [ "out" "dev" ];
-
   src = fetchFromGitHub {
     owner = "oneapi-src";
     repo = "oneTBB";
