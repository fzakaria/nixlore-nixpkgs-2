From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] haskellPackages: move knob patch to configuration-common
Date: Sun, 20 Mar 2022 19:59:38 +0000
Message-ID: <165014.patch.f60832c17a9b@nixpkgs.nixlore.dev>
In-Reply-To: <165014@nixpkgs.nixlore.dev>
References: <165014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165014/commits/f60832c17a9bb1b34e1bcb919c6e8e0377b2566c
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix    | 2 ++
 pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix | 2 --
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fe8b4d63f827..a5ff7a997577 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2372,6 +2372,8 @@ self: super: {
   # https://github.com/kuribas/mfsolve/issues/8
   mfsolve = dontCheck super.mfsolve;
 
+  knob = appendPatch ./patches/knob-ghc9.patch super.knob;
+
   # compatibility with random-fu 0.3 https://github.com/mokus0/misfortune/pull/5
   misfortune = appendPatch ./patches/misfortune-ghc9.patch (overrideCabal (drv: {
     revision = null;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index 5912b67e5ae0..f36c77d636a7 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -47,8 +47,6 @@ self: super: {
     Cabal = self.Cabal_3_6_3_0;
   });
 
-  knob = appendPatch ./patches/knob-ghc9.patch super.knob;
-
   # Jailbreaks & Version Updates
 
   # This `doJailbreak` can be removed once the following PR is released to Hackage:
