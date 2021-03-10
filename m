From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octave.pkgs.sparsersb: remove broken flag with librsb in nixpkgs
Date: Wed, 10 Mar 2021 22:04:44 +0000
Message-ID: <115838.patch.1a9fd7ddc3b1@nixpkgs.nixlore.dev>
In-Reply-To: <115838@nixpkgs.nixlore.dev>
References: <115838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115838/commits/1a9fd7ddc3b1f31215623d9b9209f00e7a83135f
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/sparsersb/default.nix | 4 +---
 pkgs/top-level/octave-packages.nix                    | 6 +-----
 2 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/octave-modules/sparsersb/default.nix b/pkgs/development/octave-modules/sparsersb/default.nix
index b8147f8d2815..ecea6c0f62e4 100644
--- a/pkgs/development/octave-modules/sparsersb/default.nix
+++ b/pkgs/development/octave-modules/sparsersb/default.nix
@@ -13,7 +13,7 @@ buildOctavePackage rec {
     sha256 = "0nl7qppa1cm51188hqhbfswlih9hmy1yz7v0f5i07z0g0kbd62xw";
   };
 
-  buildInputs = [
+  propagatedBuildInputs = [
     librsb
   ];
 
@@ -22,7 +22,5 @@ buildOctavePackage rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ KarlJoad ];
     description = "Interface to the librsb package implementing the RSB sparse matrix format for fast shared-memory sparse matrix computations";
-    # Mark this way until KarlJoad builds librsb specifically for this package.
-    broken = true;
   };
 }
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 6278a7042e1b..115b38095ed1 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -179,11 +179,7 @@ makeScope newScope (self:
 
     sockets = callPackage ../development/octave-modules/sockets { };
 
-    sparsersb = callPackage ../development/octave-modules/sparsersb {
-      librsb = null;
-      # TODO: Package the librsb library to build this package.
-      # http://librsb.sourceforge.net/
-    };
+    sparsersb = callPackage ../development/octave-modules/sparsersb { };
 
     stk = callPackage ../development/octave-modules/stk { };
 
