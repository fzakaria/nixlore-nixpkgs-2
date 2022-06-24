From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.shared-memory-ring:_3.1.0_=E2=86=92_3?= =?utf-8?q?.1.1?=
Date: Fri, 24 Jun 2022 04:44:46 +0000
Message-ID: <178829.patch.eac10891023e@nixpkgs.nixlore.dev>
In-Reply-To: <178829@nixpkgs.nixlore.dev>
References: <178829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178829/commits/eac10891023e8f59d88ff735ff2f7590aea39799
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/shared-memory-ring/default.nix          | 8 +++-----
 pkgs/development/ocaml-modules/shared-memory-ring/lwt.nix | 2 +-
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/shared-memory-ring/default.nix b/pkgs/development/ocaml-modules/shared-memory-ring/default.nix
index 17dd6183c0da..baeda2d1b152 100644
--- a/pkgs/development/ocaml-modules/shared-memory-ring/default.nix
+++ b/pkgs/development/ocaml-modules/shared-memory-ring/default.nix
@@ -10,13 +10,11 @@
 
 buildDunePackage rec {
   pname = "shared-memory-ring";
-  version = "3.1.0";
-
-  useDune2 = true;
+  version = "3.1.1";
 
   src = fetchurl {
-    url = "https://github.com/mirage/shared-memory-ring/releases/download/v${version}/shared-memory-ring-v${version}.tbz";
-    sha256 = "06350ph3rdfvybi0cgs3h3rdkmjspk3c4375rxvbdg0kza1w22x1";
+    url = "https://github.com/mirage/shared-memory-ring/releases/download/v${version}/shared-memory-ring-${version}.tbz";
+    sha256 = "sha256-KW8grij/OAnFkdUdRRZF21X39DvqayzkTWeRKwF8uoU=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/shared-memory-ring/lwt.nix b/pkgs/development/ocaml-modules/shared-memory-ring/lwt.nix
index 8f41253bab8e..e3ae1ef2e3dc 100644
--- a/pkgs/development/ocaml-modules/shared-memory-ring/lwt.nix
+++ b/pkgs/development/ocaml-modules/shared-memory-ring/lwt.nix
@@ -12,7 +12,7 @@
 buildDunePackage {
   pname = "shared-memory-ring-lwt";
 
-  inherit (shared-memory-ring) version src useDune2;
+  inherit (shared-memory-ring) version src;
 
   buildInputs = [
     ppx_cstruct
