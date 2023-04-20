From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/72] Partially revert "haskell.packages.ghc96: uses jailbreakForCurrentVersion"
Date: Thu, 20 Apr 2023 15:31:47 +0000
Message-ID: <227288.patch.22c5bd85d847@nixpkgs.nixlore.dev>
In-Reply-To: <227288@nixpkgs.nixlore.dev>
References: <227288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227288/commits/22c5bd85d8478e24874ff2b80875506f5c3711a6
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This partially reverts commit 4925760232120dc8bc26f733a692f685b86ee108.
---
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index fe20cdf7a283..0cfbc158a370 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -118,8 +118,8 @@ self: super: {
   #
 
   # base >= 4.18 is allowed in those newer versions
-  boring = jailbreakForCurrentVersion super.boring "0.2.1";
-  these = jailbreakForCurrentVersion super.these "1.2";
+  boring = assert !(self ? boring_0_2_1); doJailbreak super.boring;
+  these = assert !(self ? assoc_1_2); doJailbreak super.these;
 
   # XXX: We probably should be using semigroupoids 6.0.1 which is intended for 9.6
   semigroupoids = doJailbreak super.semigroupoids;
