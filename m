From: "Alexander Vieth" <aovieth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.graphql: remove asserts
Date: Wed, 30 Mar 2022 14:48:04 +0000
Message-ID: <166425.patch.108a2b340006@nixpkgs.nixlore.dev>
In-Reply-To: <166425@nixpkgs.nixlore.dev>
References: <166425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166425/commits/108a2b3400063ffdc46499b70b567a0c7129c1e4
X-GitHub-Login: avieth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the asserts in place, it becomes more awkward to, for example,
filter the packages in the haskell package set, because forcing graphql
causes an error. Seems to me there's nothing wrong in theory with forcing
this derivation, even if the hspec and parser-combinators versions are no
good. The problem should only arise when trying to build it.
---
 .../haskell-modules/configuration-common.nix           | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 25b80f8c25d5..9fcd52751e1c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2017,9 +2017,13 @@ self: super: {
 
   # Release 1.0.0.0 added version bounds (was unrestricted before),
   # but with too strict lower bounds for our lts-18.
-  graphql = assert pkgs.lib.versionOlder self.parser-combinators.version "1.3.0";
-    assert pkgs.lib.versionOlder self.hspec.version "2.8.2";
-    doJailbreak super.graphql;
+  graphql =
+    let
+      acceptable =
+           pkgs.lib.versionOlder self.parser-combinators.version "1.3.0"
+        && pkgs.lib.versionOlder self.hspec.version "2.8.2";
+    in
+      if acceptable then doJailbreak super.graphql else markBroken super.graphql;
 
   # https://github.com/ajscholl/basic-cpuid/pull/1
   basic-cpuid = appendPatch (pkgs.fetchpatch {
