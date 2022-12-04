From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] stdenv.mkDerivation: workaround hacks in perl cross-compilation
Date: Sun, 04 Dec 2022 01:23:57 +0000
Message-ID: <204387.patch.27bc9f492b55@nixpkgs.nixlore.dev>
In-Reply-To: <204387@nixpkgs.nixlore.dev>
References: <204387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204387/commits/27bc9f492b5580df0edb0c962ecab948a1d57449
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 7255f2ec9e15..bb40abfc911b 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -200,7 +200,18 @@ let
         if (lib.isDerivation dep && dep ? stdenv) then
           if (stdenv.buildPlatform.canExecute dep.stdenv.hostPlatform)
           then dep
-          else lib.warn "${dep.name} in ${attrs.name or attrs.pname}'s ${listName} not executable on build" dep
+          else
+            # TODO(@Artturin) remove workaround
+            # if something has __spliced then it has been spliced but may not have a buildHost
+            # example: perl's cross-compilation is bad and has some hacks
+            # perl's mini output is only created when buildPlatfom != hostPlatform
+            # > pkgsCross.aarch64-multiplatform.buildPackages.perl.mini
+            # <does not exist>
+            # > pkgsCross.aarch64-multiplatform.buildPackages.__splicedPackages.perl.mini.__spliced
+            # { targetTarget = «derivation ...perl-aarch64-unknown-linux-gnu...»; }
+            if (!dep ? __spliced) then
+              lib.warn "${dep.name} in ${attrs.name or attrs.pname}'s ${listName} not executable on build" dep
+            else dep
         else dep;
 
       nameToSplicedName = {
