From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.mirage-block: refactor `meta` attribute set
Date: Tue, 27 Oct 2020 07:29:30 +0000
Message-ID: <101825.patch.ca4e00c6e3ed@nixpkgs.nixlore.dev>
In-Reply-To: <101825@nixpkgs.nixlore.dev>
References: <101825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101825/commits/ca4e00c6e3ede410d32564f0e620831782a7f7e5
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/ocaml-modules/mirage-block/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mirage-block/default.nix b/pkgs/development/ocaml-modules/mirage-block/default.nix
index fc9a6b6f06b5..28eb4d6b28ed 100644
--- a/pkgs/development/ocaml-modules/mirage-block/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-block/default.nix
@@ -15,10 +15,10 @@ buildDunePackage rec {
 
   propagatedBuildInputs = [ cstruct lwt mirage-device ];
 
-  meta = {
+  meta = with lib; {
     description = "Block signatures and implementations for MirageOS";
     homepage = "https://github.com/mirage/mirage-block";
-    license = lib.licenses.isc;
-    maintainers = [ lib.maintainers.vbgl ];
+    license = licenses.isc;
+    maintainers = with maintainers; [ vbgl ];
   };
 }
