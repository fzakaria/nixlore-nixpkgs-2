From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.uuuu: fix tests
Date: Mon, 06 Feb 2023 07:47:09 +0000
Message-ID: <214891.patch.faf43fdbb309@nixpkgs.nixlore.dev>
In-Reply-To: <214891@nixpkgs.nixlore.dev>
References: <214891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214891/commits/faf43fdbb30981789729e1932b05f3f55949b696
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/uuuu/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/uuuu/default.nix b/pkgs/development/ocaml-modules/uuuu/default.nix
index 4473cd8217c0..ed38329ae22b 100644
--- a/pkgs/development/ocaml-modules/uuuu/default.nix
+++ b/pkgs/development/ocaml-modules/uuuu/default.nix
@@ -25,9 +25,11 @@ buildDunePackage rec {
 
   buildInputs = [ angstrom ];
 
-  nativeCheckInputs = [ re ];
+  checkInputs = [ re ];
   doCheck = true;
 
+  duneVersion = "3";
+
   meta = {
     description = "A library to normalize an ISO-8859 input to Unicode code-point";
     homepage = "https://github.com/mirage/uuuu";
