From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] ocamlPackages.ocaml-recovery-parser: use Dune 3
Date: Sun, 15 Jan 2023 11:14:14 +0000
Message-ID: <210884.patch.689c7010dea1@nixpkgs.nixlore.dev>
In-Reply-To: <210884@nixpkgs.nixlore.dev>
References: <210884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210884/commits/689c7010dea10fedb96d241c6c2208c311c8b6a2
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And disable for OCaml ≥ 5.0
---
 .../tools/ocaml/ocaml-recovery-parser/default.nix           | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix b/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
index 0aa456ee6cec..11564d4e985c 100644
--- a/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
+++ b/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchFromGitHub
+, ocaml
 , buildDunePackage
 , fix
 , menhirLib
@@ -7,12 +8,15 @@
 , gitUpdater
 }:
 
+lib.throwIf (lib.versionAtLeast ocaml.version "5.0")
+  "ocaml-recovery-parser is not available for OCaml ${ocaml.version}"
+
 buildDunePackage rec {
   pname = "ocaml-recovery-parser";
   version = "0.2.4";
 
   minimalOCamlVersion = "4.08";
-  useDune2 = true;
+  duneVersion = "3";
 
   src = fetchFromGitHub {
     owner = "serokell";
