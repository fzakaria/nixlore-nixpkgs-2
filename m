From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] haskellPackages.idris: add patch for haskeline >= 0.8
Date: Mon, 22 Feb 2021 14:19:17 +0000
Message-ID: <114005.patch.1586bec38ea4@nixpkgs.nixlore.dev>
In-Reply-To: <114005@nixpkgs.nixlore.dev>
References: <114005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114005/commits/1586bec38ea4ffac2b2e68140dce001323680470
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.8.0.0 removes the System.Console.Haskeline.MonadException module idris
1.3.3 depends on. A patch from master we pull in fixes the ensuing
compilation failure.
---
 .../haskell-modules/configuration-common.nix     | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5be8c1648a9b..7d14811ac54d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -684,11 +684,19 @@ self: super: {
     '';
   });
 
-  # The standard libraries are compiled separately.
-  # Megaparsec override is needed because https://github.com/idris-lang/Idris-dev/issues/4826
-  # declares idris1 has no plans to migrate to megaparsec-9
+  # * The standard libraries are compiled separately.
+  # * Megaparsec override is needed because https://github.com/idris-lang/Idris-dev/issues/4826
+  #   declares idris1 has no plans to migrate to megaparsec-9
+  # * We need a patch from master to fix compilation with haskeline 0.8.0
+  #   which can be removed as soon as idris 1.3.4 hits presumably.
   idris = generateOptparseApplicativeCompletion "idris" (doJailbreak (dontCheck
-    (super.idris.override { megaparsec = self.megaparsec_8_0_0; })
+    (appendPatch (super.idris.override {
+      megaparsec = self.megaparsec_8_0_0;
+    }) (pkgs.fetchpatch {
+      # compatibility with haskeline >= 0.8
+      url = "https://github.com/idris-lang/Idris-dev/commit/89a87cf666eb8b27190c779e72d0d76eadc1bc14.patch";
+      sha256 = "0fv493zlpgjsf57w0sncd4vqfkabfczp3xazjjmqw54m9rsfix35";
+    }))
   ));
 
   # https://github.com/pontarius/pontarius-xmpp/issues/105
