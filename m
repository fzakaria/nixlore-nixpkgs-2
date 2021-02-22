From: "Jake Gillberg" <jake.gillberg@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] alternative method- apply patches
Date: Mon, 22 Feb 2021 14:19:20 +0000
Message-ID: <114005.patch.5fe74a7c3e0f@nixpkgs.nixlore.dev>
In-Reply-To: <114005@nixpkgs.nixlore.dev>
References: <114005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114005/commits/5fe74a7c3e0f711f8a6e55f19ea5208814505150
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 19 ++++++++++++-------
 .../configuration-hackage2nix.yaml            |  1 -
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7d14811ac54d..aa1b76043856 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -690,13 +690,18 @@ self: super: {
   # * We need a patch from master to fix compilation with haskeline 0.8.0
   #   which can be removed as soon as idris 1.3.4 hits presumably.
   idris = generateOptparseApplicativeCompletion "idris" (doJailbreak (dontCheck
-    (appendPatch (super.idris.override {
-      megaparsec = self.megaparsec_8_0_0;
-    }) (pkgs.fetchpatch {
-      # compatibility with haskeline >= 0.8
-      url = "https://github.com/idris-lang/Idris-dev/commit/89a87cf666eb8b27190c779e72d0d76eadc1bc14.patch";
-      sha256 = "0fv493zlpgjsf57w0sncd4vqfkabfczp3xazjjmqw54m9rsfix35";
-    }))
+    (appendPatches super.idris [
+      (pkgs.fetchpatch {
+        # compatibility with haskeline >= 0.8
+        url = "https://github.com/idris-lang/Idris-dev/commit/89a87cf666eb8b27190c779e72d0d76eadc1bc14.patch";
+        sha256 = "0fv493zlpgjsf57w0sncd4vqfkabfczp3xazjjmqw54m9rsfix35";
+      }),
+      (pkgs.fetchpatch {
+        # compatibility with megaparsec >= 9
+        url = "https://github.com/idris-lang/Idris-dev/commit/6ea9bc913877d765048d7cdb7fc5aec60b196fac.patch";
+        sha256 = "0yms74d1xdxd1c08dnp45nb1ddzq54n6hqgzxx0r494wy614ir8q";
+      })
+    )
   ));
 
   # https://github.com/pontarius/pontarius-xmpp/issues/105
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 862283d80aab..f74abe73ff51 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2724,7 +2724,6 @@ extra-packages:
   - haskell-lsp == 0.23.0.0             # required by hls-plugin-api 0.7.0.0, 2021-02-08
   - haskell-lsp-types == 0.23.0.0       # required by hls-plugin-api 0.7.0.0, 2021-02-08
   - lsp-test == 0.11.0.7                # required by hls-plugin-api 0.7.0.0, 2021-02-08
-  - megaparsec == 8.0.0                 # required by idris 1.3.3 https://github.com/idris-lang/Idris-dev/issues/4826
 
 package-maintainers:
   peti:
