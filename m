From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hnix-store-core: unbreak build on darwin
Date: Thu, 11 Mar 2021 13:18:00 +0000
Message-ID: <115928.patch.5f2a9540648d@nixpkgs.nixlore.dev>
In-Reply-To: <115928@nixpkgs.nixlore.dev>
References: <115928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115928/commits/5f2a9540648df4812c84e690b9c01cff0a04482f
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7a3efeaa9e93..eeb3292c2864 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -215,8 +215,13 @@ self: super: {
   # 2020-06-05: HACK: does not pass own build suite - `dontCheck`
   hnix = generateOptparseApplicativeCompletion "hnix" (dontCheck super.hnix);
 
-  # https://github.com/haskell-nix/hnix-store/issues/127
-  hnix-store-core = addTestToolDepend super.hnix-store-core self.tasty-discover;
+  hnix-store-core = overrideCabal super.hnix-store-core (drv: {
+    # https://github.com/haskell-nix/hnix-store/issues/127
+    testToolDepends = (drv.testToolDepends or []) ++ [self.tasty-discover];
+    # Tests incorrectly assume the existence of /proc on Darwin.  Remove with
+    # next release. See: https://github.com/haskell-nix/hnix-store/issues/109
+    doCheck = !pkgs.stdenv.isDarwin;
+  });
 
   # Fails for non-obvious reasons while attempting to use doctest.
   search = dontCheck super.search;
