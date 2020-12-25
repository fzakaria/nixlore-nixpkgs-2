From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/25] cassava & attoparsec need jailbreaks to accept the latest QuickCheck.
Date: Fri, 25 Dec 2020 20:11:26 +0000
Message-ID: <107593.patch.684ed9e9facd@nixpkgs.nixlore.dev>
In-Reply-To: <107593@nixpkgs.nixlore.dev>
References: <107593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107593/commits/684ed9e9facd12c7d4f4e588a87033382c22e6cb
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 04ac84ad8dd9..8d9e67863a1e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1532,12 +1532,11 @@ self: super: {
     (pkgs.lib.optional pkgs.stdenv.isDarwin pkgs.darwin.apple_sdk.frameworks.ApplicationServices);
 
   # Break out of overspecified constraint on QuickCheck.
+  attoparsec = doJailbreak super.attoparsec;      # https://github.com/haskell/attoparsec/pull/168
+  cassava = doJailbreak super.cassava;
+  lzma = doJailbreak super.lzma;
   psqueues = doJailbreak super.psqueues;
 
-  # Break out of overspecified constraint on QuickCheck.
-  # https://github.com/haskell/attoparsec/pull/168
-  attoparsec = doJailbreak super.attoparsec;
-
   # Break out of overspecified constraint on QuickCheck.
   # https://github.com/Gabriel439/Haskell-Nix-Derivation-Library/pull/10
   nix-derivation = doJailbreak super.nix-derivation;
