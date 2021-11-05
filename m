From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/57] haskellPackages.base16: run now fixed testsuite
Date: Fri, 05 Nov 2021 06:45:36 +0000
Message-ID: <144707.patch.6ec50700ae0d@nixpkgs.nixlore.dev>
In-Reply-To: <144707@nixpkgs.nixlore.dev>
References: <144707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144707/commits/6ec50700ae0dd190cd052f986703d6b417c4860a
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 18bed39c7892..557630233b15 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1976,10 +1976,6 @@ EOT
     assert pkgs.lib.versionOlder self.hspec.version "2.8.2";
     doJailbreak super.graphql;
 
-  # Test suite doesn't build with base16-bytestring >= 1.0.0.0
-  # https://github.com/emilypi/Base16/issues/9
-  base16 = dontCheck super.base16;
-
   # gtk2hsC2hs fails to build on certain architectures (aarch64, ppc64(le), ...)
   # with a linker error. As a workaround, we build gtk2hs-buildtools with -O0
   # as suggested in the GHC thread below. An alternative to this could be to use
