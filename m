From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages: recurse into all ocamlPackages sets
Date: Sat, 06 Mar 2021 11:35:34 +0000
Message-ID: <115246.patch.d39cde02dfc8@nixpkgs.nixlore.dev>
In-Reply-To: <115246@nixpkgs.nixlore.dev>
References: <115246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115246/commits/d39cde02dfc8249270b1beb5a208b28896a64a0e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When testing changes to ocamlPackages it can often be hard to notice
avoidable regressions in older ocamlPackages sets like the
increased minimumOCamlVersion bound of a checkInput causing a dependent
package to fail to evaluate in an older set altogether. By adding
lib.recurseIntoAttrs to all ocamlPackages sets, test tools and ofborg
will also evaluate older sets, making such problems noticeable more
easily.

Additionally Hydra will build these sets and offer prebuilt packages via
the binary caches. An open question is if the stress this will cause is
_really_ worth it for older ocaml versions where also a lot of hard to
fix build failures exist at the moment (as a side note, we could use the
comprehensive build report hydra would give us to go around and try to
fix these packages or mark them as broken). I think we should at least
set recurseIntoAttrs for the 4.08 package set and above. The current
situation where you have to compile the 4.12 and 4.11 compiler yourself
is just not acceptable in my opinion.
---
 pkgs/top-level/all-packages.nix   | 4 ++--
 pkgs/top-level/ocaml-packages.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 03fcbd4d1012..b9bef69b5408 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10843,10 +10843,10 @@ in
     ocamlPackages = ocaml-ng.ocamlPackages_4_05;
   };
 
-  ocaml-ng = callPackage ./ocaml-packages.nix { };
+  ocaml-ng = recurseIntoAttrs (callPackage ./ocaml-packages.nix { });
   ocaml = ocamlPackages.ocaml;
 
-  ocamlPackages = recurseIntoAttrs ocaml-ng.ocamlPackages;
+  ocamlPackages = ocaml-ng.ocamlPackages;
 
   ocaml-crunch = ocamlPackages.crunch.bin;
 
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index a0556ccecb16..3a2dd887bb0e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -4,7 +4,7 @@ let
   liftJaneStreet = self: super: super.janeStreet // super;
 
   mkOcamlPackages = ocaml:
-    (lib.makeScope newScope (self: with self;
+    (lib.makeScope newScope (self: with self; (lib.recurseIntoAttrs
   {
     inherit ocaml;
 
@@ -1396,7 +1396,7 @@ let
 
     hol_light = callPackage ../applications/science/logic/hol_light { };
 
-  })).overrideScope' liftJaneStreet;
+  }))).overrideScope' liftJaneStreet;
 
 in let inherit (pkgs) callPackage; in rec
 {
