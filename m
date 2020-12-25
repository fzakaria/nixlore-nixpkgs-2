From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/25] haskellPackages.nix-derivation: jailbreak for QuickCheck
Date: Fri, 25 Dec 2020 20:11:25 +0000
Message-ID: <107593.patch.9de1b1b7aca0@nixpkgs.nixlore.dev>
In-Reply-To: <107593@nixpkgs.nixlore.dev>
References: <107593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107593/commits/9de1b1b7aca0fd8a19b7585620ab37ff137f0cd6
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 65f4c4db58ce..04ac84ad8dd9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1538,4 +1538,8 @@ self: super: {
   # https://github.com/haskell/attoparsec/pull/168
   attoparsec = doJailbreak super.attoparsec;
 
+  # Break out of overspecified constraint on QuickCheck.
+  # https://github.com/Gabriel439/Haskell-Nix-Derivation-Library/pull/10
+  nix-derivation = doJailbreak super.nix-derivation;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
