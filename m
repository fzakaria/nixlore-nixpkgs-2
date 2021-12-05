From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.dhall-nixpkgs: generate shell completions
Date: Sun, 05 Dec 2021 12:06:12 +0000
Message-ID: <148699.patch.eb1bdd9f8c06@nixpkgs.nixlore.dev>
In-Reply-To: <148699@nixpkgs.nixlore.dev>
References: <148699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148699/commits/eb1bdd9f8c063d74234babbbdf02b7c6b827a9af
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index be353c6e834e..a0ce8333c0e6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -951,7 +951,7 @@ self: super: {
   dhall-nixpkgs = overrideCabal (drv: {
     revision = assert !(drv ? revision); "1";
     editedCabalFile = "0ld4z4d3gw9mxyhm5g2hgw4w68izjnwrcqd6j7yhwhrblhdmqrr4";
-  }) super.dhall-nixpkgs;
+  }) (generateOptparseApplicativeCompletion "dhall-to-nixpkgs" super.dhall-nixpkgs);
 
   # https://github.com/haskell-hvr/netrc/pull/2#issuecomment-469526558
   netrc = doJailbreak super.netrc;
