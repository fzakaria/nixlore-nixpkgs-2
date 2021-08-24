From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] haskellPackages.streamly-posix: jailbreak to fix tests
Date: Tue, 24 Aug 2021 00:16:37 +0000
Message-ID: <135489.patch.3b85bd96d234@nixpkgs.nixlore.dev>
In-Reply-To: <135489@nixpkgs.nixlore.dev>
References: <135489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135489/commits/3b85bd96d2341b809a79c349d728761fd37e47bb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e54a745e2df6..59e95dcc3d77 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1939,4 +1939,7 @@ EOT
   # ghc-api-compat needlessly requires 8.10.5 exactly, but we have 8.10.6
   ghc-api-compat = doJailbreak super.ghc-api-compat;
 
+  # 2021-08-18: streamly-posix was released with hspec 2.8.2, but it works with older versions too.
+  streamly-posix = doJailbreak super.streamly-posix;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
