From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskellPackages.html-charset: fix
Date: Tue, 13 Dec 2022 11:43:35 +0000
Message-ID: <205902.patch.8605595bca74@nixpkgs.nixlore.dev>
In-Reply-To: <205902@nixpkgs.nixlore.dev>
References: <205902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205902/commits/8605595bca74b15ee1dc7f264bd6ddc009e451de
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix       | 2 ++
 .../haskell-modules/configuration-hackage2nix/broken.yaml       | 1 -
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 541cf39d10b8..8499e53d26d0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2338,4 +2338,6 @@ self: super: {
       sha256 = "sha256-ceSPBH+lzGU1OwjolcaE1BCpkKCJrvMU5G8TPeaJesM=";
     };
   } super.postgrest));
+
+  html-charset = dontCheck super.html-charset;
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index b9f06acb7089..7ed9c6af5696 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2490,7 +2490,6 @@ broken-packages:
   - HTicTacToe
   - htiled
   - htlset
-  - html-charset
   - html-parse
   - html-rules
   - html-tokenizer
