From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Partial revert of 12f343da4c2
Date: Tue, 08 Feb 2022 11:53:37 +0000
Message-ID: <158601.patch.d10aff46fc1b@nixpkgs.nixlore.dev>
In-Reply-To: <158601@nixpkgs.nixlore.dev>
References: <158601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158601/commits/d10aff46fc1b24e832b040a00a897f5c524d3cdc
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pprint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pprint/default.nix b/pkgs/development/ocaml-modules/pprint/default.nix
index 8e5a8109d652..0cdde114709c 100644
--- a/pkgs/development/ocaml-modules/pprint/default.nix
+++ b/pkgs/development/ocaml-modules/pprint/default.nix
@@ -13,8 +13,8 @@ let param =
 }; in
 
 stdenv.mkDerivation {
-  inherit (param) version;
-  pname = "ocaml${ocaml.version}-pprint";
+
+  name = "ocaml${ocaml.version}-pprint-${param.version}";
 
   src = fetchurl {
     url = "http://gallium.inria.fr/~fpottier/pprint/pprint-${param.version}.tar.gz";
