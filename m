From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] ocamlPackages.ocf: use Dune 3
Date: Tue, 02 May 2023 14:29:03 +0000
Message-ID: <229481.patch.031c36f91be5@nixpkgs.nixlore.dev>
In-Reply-To: <229481@nixpkgs.nixlore.dev>
References: <229481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229481/commits/031c36f91be588d6b7c77e6a9508b589e6fe70a2
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocf/default.nix | 2 +-
 pkgs/development/ocaml-modules/ocf/ppx.nix     | 4 +++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocf/default.nix b/pkgs/development/ocaml-modules/ocf/default.nix
index 30f589e75613..5e3c76be1a33 100644
--- a/pkgs/development/ocaml-modules/ocf/default.nix
+++ b/pkgs/development/ocaml-modules/ocf/default.nix
@@ -3,7 +3,7 @@
 buildDunePackage rec {
   pname = "ocf";
   version = "0.8.0";
-  useDune2 = true;
+  duneVersion = "3";
   minimalOCamlVersion = "4.03";
   src = fetchFromGitLab {
     domain = "framagit.org";
diff --git a/pkgs/development/ocaml-modules/ocf/ppx.nix b/pkgs/development/ocaml-modules/ocf/ppx.nix
index 0b1f6998ccad..7538bdeca167 100644
--- a/pkgs/development/ocaml-modules/ocf/ppx.nix
+++ b/pkgs/development/ocaml-modules/ocf/ppx.nix
@@ -4,7 +4,9 @@ buildDunePackage {
   pname = "ocf_ppx";
   minimalOCamlVersion = "4.11";
 
-  inherit (ocf) src version useDune2;
+  inherit (ocf) src version;
+
+  duneVersion = "3";
 
   buildInputs = [ ppxlib ocf ];
 
