From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.awa:_0.2.0_=E2=86=92_0.3.0?=
Date: Fri, 23 Jun 2023 08:24:01 +0000
Message-ID: <239315.patch.e4ba29c31d6a@nixpkgs.nixlore.dev>
In-Reply-To: <239315@nixpkgs.nixlore.dev>
References: <239315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239315/commits/e4ba29c31d6a15fc51e6d64a957edb00e9ca655d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/awa/default.nix |  7 +++----
 pkgs/development/ocaml-modules/awa/lwt.nix    | 21 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 --
 3 files changed, 3 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/awa/lwt.nix

diff --git a/pkgs/development/ocaml-modules/awa/default.nix b/pkgs/development/ocaml-modules/awa/default.nix
index 6b52ddf01f1a..4c92b58bdbc6 100644
--- a/pkgs/development/ocaml-modules/awa/default.nix
+++ b/pkgs/development/ocaml-modules/awa/default.nix
@@ -8,14 +8,13 @@
 
 buildDunePackage rec {
   pname = "awa";
-  version = "0.2.0";
+  version = "0.3.0";
 
-  minimalOCamlVersion = "4.08";
-  duneVersion = "3";
+  minimalOCamlVersion = "4.10";
 
   src = fetchurl {
     url = "https://github.com/mirage/awa-ssh/releases/download/v${version}/awa-${version}.tbz";
-    hash = "sha256-hsmTuoubBdsEyGe8zmfG7JihY0LFM4lErpPKUVobIX8=";
+    hash = "sha256-BtbReSnnAN+u1Vy63afO1yheoDqsIRU2rig0y1QDtuw=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/awa/lwt.nix b/pkgs/development/ocaml-modules/awa/lwt.nix
deleted file mode 100644
index 241df784ad59..000000000000
--- a/pkgs/development/ocaml-modules/awa/lwt.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ buildDunePackage, awa
-, cstruct, mtime, lwt, cstruct-unix, mirage-crypto-rng
-}:
-
-buildDunePackage {
-  pname = "awa-lwt";
-
-  inherit (awa) version src;
-
-  duneVersion = "3";
-
-  propagatedBuildInputs = [
-    awa cstruct mtime lwt mirage-crypto-rng
-  ];
-
-  doCheck = true;
-  nativeCheckInputs = [ awa ];
-  checkInputs = [ cstruct-unix ];
-
-  meta = awa.meta // { mainProgram = "awa_lwt_server"; };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 11547ffad976..069de69a7837 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -56,8 +56,6 @@ let
 
     awa = callPackage ../development/ocaml-modules/awa { mtime = mtime_1; };
 
-    awa-lwt = callPackage ../development/ocaml-modules/awa/lwt.nix { mtime = mtime_1; };
-
     awa-mirage = callPackage ../development/ocaml-modules/awa/mirage.nix { mtime = mtime_1; };
 
     ### B ###
