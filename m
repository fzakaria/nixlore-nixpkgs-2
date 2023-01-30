From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.pbkdf: use Dune 3
Date: Mon, 30 Jan 2023 06:28:54 +0000
Message-ID: <213512.patch.8303bef3872b@nixpkgs.nixlore.dev>
In-Reply-To: <213512@nixpkgs.nixlore.dev>
References: <213512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213512/commits/8303bef3872bf20194f464eb222ae10ffb5a7ba4
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pbkdf/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/pbkdf/default.nix b/pkgs/development/ocaml-modules/pbkdf/default.nix
index 41dc6394e84c..5dedd200a825 100644
--- a/pkgs/development/ocaml-modules/pbkdf/default.nix
+++ b/pkgs/development/ocaml-modules/pbkdf/default.nix
@@ -10,12 +10,14 @@ buildDunePackage rec {
   pname = "pbkdf";
   version = "1.2.0";
 
+  duneVersion = "3";
+
   src = fetchzip {
     url = "https://github.com/abeaumont/ocaml-pbkdf/archive/${version}.tar.gz";
     sha256 = "sha256-dGi4Vw+7VBpK/NpJ6zdpogm+E6G/oJovXCksJBSmqjI=";
   };
 
-  minimalOCamlVersion = "4.07";
+  minimalOCamlVersion = "4.08";
   propagatedBuildInputs = [ cstruct mirage-crypto ];
   nativeCheckInputs = [ alcotest ];
   doCheck = true;
