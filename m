From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/37] haskell-language-server: default to statically linking haskell deps
Date: Mon, 14 Feb 2022 17:52:20 +0000
Message-ID: <160015.patch.ea5e44283349@nixpkgs.nixlore.dev>
In-Reply-To: <160015@nixpkgs.nixlore.dev>
References: <160015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160015/commits/ea5e442833495d5ebef2a81ba3d5933e5fe880d5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means we don't use the system linker by default, but decreases
closure size significantly, as we no longer reference every supported
version GHC.
---
 .../tools/haskell/haskell-language-server/withWrapper.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
index ff1f4323cead..511412ef155c 100644
--- a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
+++ b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
@@ -2,7 +2,7 @@
 , stdenv
 , supportedGhcVersions ? [ "884" "8107" "902" ]
     ++ lib.optionals (!stdenv.hostPlatform.isAarch64) [ "921" ]
-, dynamic ? true
+, dynamic ? false
 , haskellPackages
 , haskell
 }:
