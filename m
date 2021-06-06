From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.crowbar: lock pprint to 20171003
Date: Sun, 06 Jun 2021 01:56:25 +0000
Message-ID: <125894.patch.01e7064c184c@nixpkgs.nixlore.dev>
In-Reply-To: <125894@nixpkgs.nixlore.dev>
References: <125894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125894/commits/01e7064c184c0aa4cc0e1c12aac038ca414b836f
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/crowbar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/crowbar/default.nix b/pkgs/development/ocaml-modules/crowbar/default.nix
index e114e7d8433a..b756470146be 100644
--- a/pkgs/development/ocaml-modules/crowbar/default.nix
+++ b/pkgs/development/ocaml-modules/crowbar/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, buildDunePackage, fetchFromGitHub, ocplib-endian, cmdliner, afl-persistent
-, calendar, fpath, pprint, uutf, uunf, uucp }:
+, calendar, fpath, pprint_20171003, uutf, uunf, uucp }:
 
 buildDunePackage rec {
   pname = "crowbar";
@@ -20,7 +20,7 @@ buildDunePackage rec {
   postPatch = "rm -rf examples/xmldiff";
 
   propagatedBuildInputs = [ ocplib-endian cmdliner afl-persistent ];
-  checkInputs = [ calendar fpath pprint uutf uunf uucp ];
+  checkInputs = [ calendar fpath pprint_20171003 uutf uunf uucp ];
   # uunf is broken on aarch64
   doCheck = !stdenv.isAarch64;
 
