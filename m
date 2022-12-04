From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] stdenv.mkDerivation: workaround
Date: Sun, 04 Dec 2022 01:23:58 +0000
Message-ID: <204387.patch.6e027e026741@nixpkgs.nixlore.dev>
In-Reply-To: <204387@nixpkgs.nixlore.dev>
References: <204387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204387/commits/6e027e026741cc3c4bacf921dac02a15df4876cf
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index bb40abfc911b..e1d3e434fe0b 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -210,7 +210,10 @@ let
             # > pkgsCross.aarch64-multiplatform.buildPackages.__splicedPackages.perl.mini.__spliced
             # { targetTarget = «derivation ...perl-aarch64-unknown-linux-gnu...»; }
             if (!dep ? __spliced) then
-              lib.warn "${dep.name} in ${attrs.name or attrs.pname}'s ${listName} not executable on build" dep
+              # workaround overrideAttrs not preserving splicing https://github.com/NixOS/nixpkgs/issues/132651
+              if (!dep ? pythonSitePackages && !dep ? provides && !dep ? pythonAttr) then
+                lib.warn "${dep.name} in ${attrs.name or attrs.pname}'s ${listName} not executable on build" dep
+              else dep
             else dep
         else dep;
 
