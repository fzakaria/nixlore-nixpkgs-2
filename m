From: "Joe Gomain Hoyes" <gomain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spago: add cli completion
Date: Thu, 13 Aug 2020 10:49:47 +0000
Message-ID: <95326.patch.dfe7cb9480fb@nixpkgs.nixlore.dev>
In-Reply-To: <95326@nixpkgs.nixlore.dev>
References: <95326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95326/commits/dfe7cb9480fb428a84b85967cd68dca7cc4ab6d0
X-GitHub-Login: gomain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 54c4e7c5465b..131ad6ede3eb 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -972,6 +972,9 @@ self: super: {
     # Generate shell completions
     generateOptparseApplicativeCompletion "purs" dontHaddockPurescript;
 
+  # Generate shell completion for spago
+  spago = generateOptparseApplicativeCompletion "spago" super.spago;
+
   # 2020-06-05: HACK: Package can not pass test suite,
   # Upstream Report: https://github.com/kcsongor/generic-lens/issues/83
   generic-lens = dontCheck super.generic-lens;
