From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update callCabal2nixWithOptions ref to use self
Date: Sun, 09 Oct 2022 21:32:05 +0000
Message-ID: <195285.patch.74e2574979c5@nixpkgs.nixlore.dev>
In-Reply-To: <195285@nixpkgs.nixlore.dev>
References: <195285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195285/commits/74e2574979c5cef883d36794d181d65820c8371c
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/make-package-set.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index d43e01d24911..7e00450c275b 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -204,7 +204,7 @@ let
           ) (callPackageKeepDeriver expr args);
 
     callCabal2nixWithOptions = name: src: extraCabal2nixOptions: args:
-      callCabal2nixWithOptions' {
+      self.callCabal2nixWithOptions' {
         inherit name src extraCabal2nixOptions;
       } args;
 
