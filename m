From: "Vincent Fischer" <fischervincent98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] isabelle-emacs: init at 2022
Date: Fri, 28 Oct 2022 09:02:59 +0000
Message-ID: <198234.patch.66de0a53a38f@nixpkgs.nixlore.dev>
In-Reply-To: <198234@nixpkgs.nixlore.dev>
References: <198234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198234/commits/66de0a53a38f925fdd93414b372c3b197637a002
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/isabelle/default.nix        | 25 +++++++++++----
 pkgs/top-level/all-packages.nix               | 32 +++++++++++++++++++
 2 files changed, 51 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
index 5f9dcede8bbe..f34ae461c3e1 100644
--- a/pkgs/applications/science/logic/isabelle/default.nix
+++ b/pkgs/applications/science/logic/isabelle/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, coreutils, nettools, java, scala_3, polyml, z3, veriT, vampire, eprover-ho, naproche, rlwrap, perl, makeDesktopItem, isabelle-components, isabelle, symlinkJoin, fetchhg, srcRev ? null, srcSha256 ? null, srcUrl ? "https://isabelle.sketis.net/repos/isabelle" }:
+{ lib, stdenv, fetchurl, coreutils, nettools, java, scala_3, polyml, z3, veriT, vampire, eprover-ho, naproche, rlwrap, perl, makeDesktopItem, isabelle-components, isabelle, symlinkJoin, fetchhg, fetchFromGitHub, srcRev ? null, srcSha256 ? null, srcHG ? "https://isabelle.sketis.net/repos/isabelle", srcGH ? null, }:
 # nettools needed for hostname
 
 let
@@ -27,12 +27,25 @@ let
       cp libsha1.so $out/lib/
     '';
   };
-  hgSrc = if srcRev != null then
+  vcSrc = if srcRev != null then (
+    if srcGH != null then
+      builtins.throw "only set srcGH or srcRev"
+      else
     fetchhg {
-      url = srcUrl;
+      url = srcHG;
       rev = srcRev;
       sha256 = srcSha256;
-    } else null;
+    })
+          else (
+      if srcGH != null then
+        fetchFromGitHub {
+          owner = srcGH.owner;
+          repo = srcGH.repo;
+          rev = srcGH.rev;
+          sha256 = srcGH.sha256;
+        } else null
+    );
+
 in stdenv.mkDerivation rec {
   pname = "isabelle";
   version = "2022";
@@ -63,9 +76,9 @@ in stdenv.mkDerivation rec {
     sourceRoot=${dirname}
   '' else null;
 
-  prePatch = if hgSrc == null then null else ''
+  prePatch = if vcSrc == null then null else ''
     rm -r src
-    cp -r ${hgSrc}/src ./
+    cp -r ${vcSrc}/src ./
     chmod -R +w ./src
   '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2813125ad601..aa3e6526b77f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35629,6 +35629,38 @@ with pkgs;
       };
     });
   };
+
+  isabelle-emacs = callPackage ../applications/science/logic/isabelle {
+    srcGH = {
+      owner = "m-fleury";
+      repo = "isabelle-emacs";
+      rev = "e29452ff674e2cd1f6467ba1949dd2401657e90f";
+      sha256="sha256-8w/+DWX7sKTYsRhTO1T9Z/RWykuj/BidnUETk/zm/5U=";
+    };
+    polyml = polyml.overrideAttrs (_: {
+      pname = "polyml-for-isabelle";
+      version = "2022";
+     configureFlags = [ "--enable-intinf-as-int" "--with-gmp" "--disable-shared" ];
+      buildFlags = [ "compiler" ];
+      src = fetchFromGitHub {
+        owner = "polyml";
+        repo = "polyml";
+        rev = "bafe319bc3a65bf63bd98a4721a6f4dd9e0eabd6";
+        sha256 = "1ygs09zzq8icq1gc8qf4sb24lxx7sbcyd5hw3vw67a3ryaki0qw2";
+      };
+    });
+
+    java = openjdk17;
+    z3 = z3_4_4_0.overrideAttrs (_: {
+      src = fetchFromGitHub {
+        owner = "Z3Prover";
+        repo = "z3";
+        rev = "0482e7fe727c75e259ac55a932b28cf1842c530e";
+        sha256 = "1m53avlljxqd2p8w266ksmjywjycsd23h224yn786qsnf36dr63x";
+      };
+    });
+  };
+
   isabelle-components = recurseIntoAttrs (callPackage ../applications/science/logic/isabelle/components { });
 
   iprover = callPackage ../applications/science/logic/iprover { };
