From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages: make meta.position point to the right location
Date: Sun, 28 Feb 2021 11:40:01 +0000
Message-ID: <114647.patch.d7e5571e1de8@nixpkgs.nixlore.dev>
In-Reply-To: <114647@nixpkgs.nixlore.dev>
References: <114647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114647/commits/d7e5571e1de8709c16db811131c2397c0290fe4a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently on master meta.position points to lib/attrsets.nix:362 for
all perlPackages. The culprit turns out to be lib.recursiveUpdate which
does the heavy lifting of merging the meta set provided in
perl-packages.nix and the preset values for homepage and platforms.
This function internally uses lib.zipAttrsWithNames.

The fix is just removing lib.recursiveUpdate and merging the meta set
manually because the rest of the stuff we are looking to merge in
buildPerlPackage is not nested.

Note that this fix only corrects the situation for perlPackages that set
meta.description: If meta.description is missing, stdenv.mkDerivation
tries to find name and version which are currently always redefined in
buildPerlPackage, so meta.position will point to
`pkgs/development/perl-modules/generic/default.nix` in those cases.
However the removal of the `name` and `version` redefinitions there are
a pending TODO, so this should fix itself at some point. Also it is
entirely possible to just add descriptions for the remaining
perlPackages without one (which wouldn't be good anyways)!
---
 pkgs/development/perl-modules/generic/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
index c7b57eae9067..f7ef429ff626 100644
--- a/pkgs/development/perl-modules/generic/default.nix
+++ b/pkgs/development/perl-modules/generic/default.nix
@@ -10,8 +10,6 @@ assert attrs?pname -> !(attrs?name);
  else
   (x: x))
 toPerlModule(stdenv.mkDerivation (
-  (
-  lib.recursiveUpdate
   {
     outputs = [ "out" "devdoc" ];
 
@@ -31,11 +29,13 @@ toPerlModule(stdenv.mkDerivation (
     # https://metacpan.org/pod/release/XSAWYERX/perl-5.26.0/pod/perldelta.pod#Removal-of-the-current-directory-%28%22.%22%29-from-@INC
     PERL_USE_UNSAFE_INC = "1";
 
-    meta.homepage = "https://metacpan.org/release/${lib.getName attrs}"; # TODO: phase-out `attrs.name`
-    meta.platforms = perl.meta.platforms;
+    meta = {
+      homepage = "https://metacpan.org/release/${lib.getName attrs}"; # TODO: phase-out `attrs.name`
+      platforms = perl.meta.platforms;
+    } // (attrs.meta or {});
   }
-  attrs
-  )
+  //
+  (builtins.removeAttrs attrs [ "meta" ])
   //
   {
     pname = "perl${perl.version}-${lib.getName attrs}"; # TODO: phase-out `attrs.name`
