From: "Siva Mahadevan" <me@svmhdvn.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/32] remove dontCheck on singletons
Date: Wed, 24 Jun 2020 19:36:31 +0000
Message-ID: <91435.patch.9ed1387ab674@nixpkgs.nixlore.dev>
In-Reply-To: <91435@nixpkgs.nixlore.dev>
References: <91435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91435/commits/9ed1387ab674e9d354cce375ded26b4ddb2353ad
X-GitHub-Login: svmhdvn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8862cc91bc1c..ea3f9087e25a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -640,9 +640,6 @@ self: super: {
   # https://github.com/pxqr/base32-bytestring/issues/4
   base32-bytestring = dontCheck super.base32-bytestring;
 
-  # https://github.com/goldfirere/singletons/issues/122
-  singletons = dontCheck super.singletons;
-
   # Djinn's last release was 2014, incompatible with Semigroup-Monoid Proposal
   # https://github.com/augustss/djinn/pull/8
   djinn = appendPatch super.djinn (pkgs.fetchpatch {
