From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml_4_00_1, ocaml_4_03: mark as insecure
Date: Mon, 26 Apr 2021 18:35:29 +0000
Message-ID: <120772.patch.9438bcd873c9@nixpkgs.nixlore.dev>
In-Reply-To: <120772@nixpkgs.nixlore.dev>
References: <120772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120772/commits/9438bcd873c972a0f8297e5a5c8b1481ba552ece
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although virtually all OCaml versions before 4.05 are affected by at
least one CVE, we only mark 4.00.1 and 4.03.0 as insecure for now
because we don't actually depend on them for anything in nixpkgs.

The other versions warrant future clean up.

Marking as insecure is a first step towards removing the two
corresponding ocamlPackages sets completely.
---
 pkgs/development/compilers/ocaml/4.00.1.nix  | 5 +++++
 pkgs/development/compilers/ocaml/4.03.nix    | 6 ++++++
 pkgs/development/compilers/ocaml/generic.nix | 4 ++--
 3 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ocaml/4.00.1.nix b/pkgs/development/compilers/ocaml/4.00.1.nix
index 93e08740ddd8..7a2c8d4d468b 100644
--- a/pkgs/development/compilers/ocaml/4.00.1.nix
+++ b/pkgs/development/compilers/ocaml/4.00.1.nix
@@ -62,6 +62,11 @@ stdenv.mkDerivation rec {
       '';
 
     platforms = with platforms; linux;
+
+    knownVulnerabilities = [
+      "CVE-2015-8869"
+      "CVE-2017-9779"
+    ];
   };
 
 }
diff --git a/pkgs/development/compilers/ocaml/4.03.nix b/pkgs/development/compilers/ocaml/4.03.nix
index 0bbe82330419..b4c5dc15c42c 100644
--- a/pkgs/development/compilers/ocaml/4.03.nix
+++ b/pkgs/development/compilers/ocaml/4.03.nix
@@ -3,4 +3,10 @@ import ./generic.nix {
   minor_version = "03";
   patch_version = "0";
   sha256 = "09p3iwwi55r6rbrpyp8f0wmkb0ppcgw67yxw6yfky60524wayp39";
+  meta = {
+    knownVulnerabilities = [
+      "CVE-2015-8869"
+      "CVE-2017-9779"
+    ];
+  };
 }
diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index d9853dd642ab..3aaa3521705a 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -1,4 +1,4 @@
-{ minor_version, major_version, patch_version
+{ minor_version, major_version, patch_version, meta ? {}
 , ...}@args:
 let
   versionNoPatch = "${toString major_version}.${toString minor_version}";
@@ -110,7 +110,7 @@ stdenv.mkDerivation (args // {
 
     platforms = with platforms; linux ++ darwin;
     broken = stdenv.isAarch64 && !lib.versionAtLeast version "4.06";
-  };
+  } // meta;
 
 })
 
