From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/31] doc/stdenv: Document __structuredAttrs
Date: Sun, 19 Feb 2023 23:31:19 +0000
Message-ID: <217243.patch.b38a3649fc63@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/b38a3649fc6311cf7d193424fd9a8aad9654f01a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md | 11 +++++++++++
 pkgs/top-level/config.nix    |  2 +-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 38d7b424e4ea..b12652937089 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -377,6 +377,17 @@ Benefits of `__cleanAttrs`:
  - Package authors know which variables are intended for use by the builder. They can change the builder environment with confidence that they don't break consumers of their package.
  - It is a little bit more efficient in terms of CPU cycles and memory use.
 
+#### `__structuredAttrs` {#var-__structuredAttrs}
+
+When `__structuredAttrs = true` is passed to `mkDerivation`, derivation attributes are serialized in JSON format and made available to the builder through a `.attrs.json` file. This will
+
+ - allow large values to be passed,
+ - eliminate the need for `passAsFile`,
+ - allow for finer grained settings such as [`outputChecks`](https://nixos.org/manual/nix/unstable/language/advanced-attributes.html?highlight=__struct#adv-attr-outputChecks),
+ - turn non-nested arrays into bash arrays rather than a concatenated string.
+
+See [`__structuredAttrs` in the Nix manual](https://nixos.org/manual/nix/unstable/language/advanced-attributes.html#adv-attr-structuredAttrs).
+
 #### `passthru` {#var-stdenv-passthru}
 
 This is an attribute set which can be filled with arbitrary values. For example:
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 1de93a9f3fde..f75a4167bd84 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -48,7 +48,7 @@ let
     };
 
     structuredAttrsByDefault = mkMassRebuild {
-      feature = "set `__structuredAttrs` to true by default";
+      feature = "set [`__structuredAttrs`](#var-__structuredAttrs) to true by default";
     };
 
     enableParallelBuildingByDefault = mkMassRebuild {
