From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.awa: 0.0.5 -> 0.1.0
Date: Thu, 24 Mar 2022 13:19:30 +0000
Message-ID: <165611.patch.a98ea8e4ec53@nixpkgs.nixlore.dev>
In-Reply-To: <165611@nixpkgs.nixlore.dev>
References: <165611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165611/commits/a98ea8e4ec53739e6e55aa8034faa5baa46be8c1
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/awa/default.nix | 4 ++--
 pkgs/development/ocaml-modules/awa/mirage.nix  | 3 ++-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/awa/default.nix b/pkgs/development/ocaml-modules/awa/default.nix
index d870ab865053..a6ad6046e911 100644
--- a/pkgs/development/ocaml-modules/awa/default.nix
+++ b/pkgs/development/ocaml-modules/awa/default.nix
@@ -8,14 +8,14 @@
 
 buildDunePackage rec {
   pname = "awa";
-  version = "0.0.5";
+  version = "0.1.0";
 
   minimumOCamlVersion = "4.07";
   useDune2 = true;
 
   src = fetchurl {
     url = "https://github.com/mirage/awa-ssh/releases/download/v${version}/awa-${version}.tbz";
-    sha256 = "14hqzmikp3hlynhs0wnwj2491106if183swsl7ldk4215a0b7ms4";
+    sha256 = "sha256-aPnFDp52oYVHr/56lFw0gtVJ0KvHawyM5FGtpHPOVY8=";
   };
 
   nativeBuildInputs = [ ppx_cstruct ];
diff --git a/pkgs/development/ocaml-modules/awa/mirage.nix b/pkgs/development/ocaml-modules/awa/mirage.nix
index 4f9b425f8a01..92f6346a1678 100644
--- a/pkgs/development/ocaml-modules/awa/mirage.nix
+++ b/pkgs/development/ocaml-modules/awa/mirage.nix
@@ -1,5 +1,6 @@
 { buildDunePackage, awa
 , cstruct, mtime, lwt, mirage-flow, mirage-clock, logs
+, mirage-time, duration
 }:
 
 buildDunePackage {
@@ -8,7 +9,7 @@ buildDunePackage {
   inherit (awa) version src useDune2;
 
   propagatedBuildInputs = [
-    awa cstruct mtime lwt mirage-flow mirage-clock logs
+    awa cstruct mtime lwt mirage-flow mirage-clock logs mirage-time duration
   ];
 
   inherit (awa) meta;
