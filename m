From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.tezos-bls12-381-polynomial: 0.1.2 -> 0.1.3
Date: Mon, 24 Oct 2022 07:56:22 +0000
Message-ID: <197507.patch.9f8cb7c63a50@nixpkgs.nixlore.dev>
In-Reply-To: <197507@nixpkgs.nixlore.dev>
References: <197507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197507/commits/9f8cb7c63a508ee18a915ab7fb8beae29f8f0074
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/tezos-bls12-381-polynomial/default.nix   | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tezos-bls12-381-polynomial/default.nix b/pkgs/development/ocaml-modules/tezos-bls12-381-polynomial/default.nix
index 9a157c4db0f8..9723127a1de8 100644
--- a/pkgs/development/ocaml-modules/tezos-bls12-381-polynomial/default.nix
+++ b/pkgs/development/ocaml-modules/tezos-bls12-381-polynomial/default.nix
@@ -4,6 +4,7 @@
   buildDunePackage,
   bls12-381,
   data-encoding,
+  bigstringaf,
   alcotest,
   alcotest-lwt,
   bisect_ppx,
@@ -12,16 +13,16 @@
 
 buildDunePackage rec {
   pname = "tezos-bls12-381-polynomial";
-  version = "0.1.2";
+  version = "0.1.3";
   duneVersion = "3";
   src = fetchFromGitLab {
     owner = "nomadic-labs/cryptography";
     repo = "privacy-team";
     rev = "v${version}";
-    sha256 = "sha256-HVeKZCPBRJWQXkcI2J7Fl4qGviYLD5x+4W4pAY/W4jA=";
+    sha256 = "sha256-H1Wog3GItTIVsawr9JkyyKq+uGqbTQPTR1dacpmxLbs=";
   };
 
-  propagatedBuildInputs = [bls12-381 data-encoding];
+  propagatedBuildInputs = [bls12-381 data-encoding bigstringaf];
 
   checkInputs = [alcotest alcotest-lwt bisect_ppx qcheck-alcotest];
 
