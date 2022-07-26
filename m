From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] haskell.packages.ghc941.terminfo: not a core pkg if cross compiling
Date: Tue, 26 Jul 2022 19:06:16 +0000
Message-ID: <183007.patch.5a1b7ea73580@nixpkgs.nixlore.dev>
In-Reply-To: <183007@nixpkgs.nixlore.dev>
References: <183007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183007/commits/5a1b7ea73580cd1bc8658d6d8a56061b2c11e134
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference #182873 and #182785.
---
 pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 2f3cc0dd5e43..6b78a528a05b 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -39,7 +39,8 @@ self: super: {
   stm = null;
   system-cxx-std-lib = null;
   template-haskell = null;
-  terminfo = null;
+  # GHC only builds terminfo if it is a native compiler
+  terminfo = if pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform then null else self.terminfo_0_4_1_5;
   text = null;
   time = null;
   transformers = null;
