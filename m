From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhall-json fails to build
Date: Thu, 07 Jan 2021 21:27:28 +0000
Message-ID: <108597.c756395921@nixpkgs.nixlore.dev>
In-Reply-To: <108597@nixpkgs.nixlore.dev>
References: <108597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108597#issuecomment-756395921
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually works

```patch
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 05740979b8a..de9b06c5ca6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -937,7 +937,18 @@ self: super: {
 
   # Generate cli completions for dhall.
   dhall = generateOptparseApplicativeCompletion "dhall" super.dhall;
-  dhall-json = generateOptparseApplicativeCompletions ["dhall-to-json" "dhall-to-yaml"] super.dhall-json;
+  dhall-json = let
+    tastyHunitWithOverrides = self.tasty-hunit.override {
+      tasty = pkgs.haskellPackages.tasty_1_4_0_2;
+    };
+
+    dhallJsonWithOverrides = super.dhall-json.override {
+      tasty-hunit = tastyHunitWithOverrides;
+      tasty-silver = self.tasty-silver.override {
+        tasty-hunit = tastyHunitWithOverrides;
+      };
+    };
+    in generateOptparseApplicativeCompletions ["dhall-to-json" "dhall-to-yaml"] dhallJsonWithOverrides;
   dhall-nix = generateOptparseApplicativeCompletion "dhall-to-nix" super.dhall-nix;
 
   # https://github.com/haskell-hvr/netrc/pull/2#issuecomment-469526558

```

I wanted to post it right away so I have more time to make up an elaborate explanation rather than admitting I tried more or less random overrides.

I don't know if this is idiomatic but if it's okay one of us should turn it into a PR?
