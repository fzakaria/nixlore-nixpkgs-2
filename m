From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.dependent-sum-template: fix
Date: Tue, 25 Jul 2023 10:21:28 +0000
Message-ID: <245359.patch.6c6105d16056@nixpkgs.nixlore.dev>
In-Reply-To: <245359@nixpkgs.nixlore.dev>
References: <245359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245359/commits/6c6105d16056e9b9941b3dd7a427302b73ee18af
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build with GHC 9.0, 9.2 and 9.4

Also remove no longer needed jailbreak on dependent-sum
---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 26381504308a..9568bb27070c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1705,8 +1705,13 @@ self: super: {
   # https://github.com/adnelson/semver-range/issues/15
   semver-range = dontCheck super.semver-range;
 
-  # https://github.com/obsidiansystems/dependent-sum/issues/55
-  dependent-sum = doJailbreak super.dependent-sum;
+  # https://github.com/obsidiansystems/dependent-sum-template/issues/5
+  # https://github.com/obsidiansystems/dependent-sum-template/pull/2
+  dependent-sum-template = appendPatch (pkgs.fetchpatch {
+    url = "https://github.com/obsidiansystems/dependent-sum-template/pull/2.patch";
+    excludes = [ ".github/*" ];
+    hash = "sha256-9LGZ7a+9A2lYQPQ/COprak+XBUuJgkvgoyUFJJyYxYU=";
+  }) (dontCheck super.dependent-sum-template);
 
   # 2022-06-19: Disable checks because of https://github.com/reflex-frp/reflex/issues/475
   reflex = doJailbreak (dontCheck super.reflex);
