From: "Artturi" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update default.nix
Date: Wed, 17 Feb 2021 03:32:22 +0000
Message-ID: <113360.patch.f0833fbdd80c@nixpkgs.nixlore.dev>
In-Reply-To: <113360@nixpkgs.nixlore.dev>
References: <113360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113360/commits/f0833fbdd80c5d8698b6c0998baaa85fd43c09fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/inform6/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/inform6/default.nix b/pkgs/development/compilers/inform6/default.nix
index 57a7ef3c1b91..bbb679dd838b 100644
--- a/pkgs/development/compilers/inform6/default.nix
+++ b/pkgs/development/compilers/inform6/default.nix
@@ -1,12 +1,14 @@
-{ lib, stdenv, fetchurl, perl }:
+{ lib, stdenv, fetchFromGitLab, perl }:
 
 stdenv.mkDerivation rec {
   pname = "inform6";
   version = "6.34-6.12.4-1";
 
-  src = fetchurl  {
-    url = "https://ifarchive.org/if-archive/infocom/compilers/inform6/source/inform-${version}.tar.gz";
-    sha256 = "sha256-jMGYPHu+1/I/zzzVSf6NwQsaUGuVEpw16fYdLnm4UpU=";
+  src = fetchFromGitLab {
+    owner = "DavidGriffith";
+    repo = "inform6unix";
+    rev = version;
+    hash = "1mfgr9vzm7nwxnh13hfpvpyc9dbzi9a4sfi1b4wypqc2rb5q7n6r";
   };
 
   buildInputs = [ perl ];
