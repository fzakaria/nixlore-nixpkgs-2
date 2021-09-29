From: "Jens Nolte" <git@queezle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] haskell.packages.ghc921: use network_3_1_2_2
Date: Wed, 29 Sep 2021 21:47:49 +0000
Message-ID: <139967.patch.93f38e0a7b45@nixpkgs.nixlore.dev>
In-Reply-To: <139967@nixpkgs.nixlore.dev>
References: <139967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139967/commits/93f38e0a7b45bd04683b9d51c4bd0f2a6c65ee5e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
index b870ed6937f9..6826e6174a55 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
@@ -63,6 +63,7 @@ self: super: {
   HTTP = overrideCabal (doJailbreak super.HTTP) (drv: { postPatch = "sed -i -e 's,! Socket,!Socket,' Network/TCP.hs"; });
   integer-logarithms = overrideCabal (doJailbreak super.integer-logarithms) (drv: { postPatch = "sed -i -e 's,integer-gmp <1.1,integer-gmp < 2,' integer-logarithms.cabal"; });
   lukko = doJailbreak super.lukko;
+  network = super.network_3_1_2_2;
   parallel = doJailbreak super.parallel;
   primitive = doJailbreak super.primitive;
   regex-posix = doJailbreak super.regex-posix;
