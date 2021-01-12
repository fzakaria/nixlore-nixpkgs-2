From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.nonstd: fix fetch error by using fetchzip
Date: Tue, 12 Jan 2021 19:00:52 +0000
Message-ID: <109141.patch.e6597fba0d56@nixpkgs.nixlore.dev>
In-Reply-To: <109141@nixpkgs.nixlore.dev>
References: <109141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109141/commits/e6597fba0d56ce0b413d157f4ab90cf09ead77c2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/nonstd/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/nonstd/default.nix b/pkgs/development/ocaml-modules/nonstd/default.nix
index 150edb3174c4..a584f7bc9ed1 100644
--- a/pkgs/development/ocaml-modules/nonstd/default.nix
+++ b/pkgs/development/ocaml-modules/nonstd/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromBitbucket, buildDunePackage }:
+{ lib, fetchzip, buildDunePackage }:
 
 buildDunePackage rec {
   pname = "nonstd";
@@ -6,10 +6,8 @@ buildDunePackage rec {
 
   minimumOCamlVersion = "4.02";
 
-  src = fetchFromBitbucket {
-    owner = "smondet";
-    repo = pname;
-    rev = "${pname}.${version}";
+  src = fetchzip {
+    url = "https://bitbucket.org/smondet/${pname}/get/${pname}.${version}.tar.gz";
     sha256 = "0ccjwcriwm8fv29ij1cnbc9win054kb6pfga3ygzdbjpjb778j46";
   };
 
