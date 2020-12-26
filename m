From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.mirage-block-unix: depend io-page-unix
Date: Sat, 26 Dec 2020 21:19:57 +0000
Message-ID: <107667.patch.9a0070616f03@nixpkgs.nixlore.dev>
In-Reply-To: <107667@nixpkgs.nixlore.dev>
References: <107667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107667/commits/9a0070616f03f23309a7d72bf887a9a95ea379e2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mirage-block-unix/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/mirage-block-unix/default.nix b/pkgs/development/ocaml-modules/mirage-block-unix/default.nix
index a24c4c9e821f..8fab18689226 100644
--- a/pkgs/development/ocaml-modules/mirage-block-unix/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-block-unix/default.nix
@@ -15,7 +15,8 @@ buildDunePackage rec {
 
   minimumOCamlVersion = "4.06";
 
-  propagatedBuildInputs = [ cstruct-lwt logs mirage-block rresult uri ];
+  propagatedBuildInputs =
+    [ cstruct-lwt io-page-unix logs mirage-block rresult uri ];
 
   doCheck = true;
   checkInputs = [ diet io-page-unix ounit ];
