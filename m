From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.mirage-console:_4.0.0_=E2=86=92_5.1.0?=
Date: Wed, 29 Jun 2022 04:57:03 +0000
Message-ID: <179514.patch.604a9086940c@nixpkgs.nixlore.dev>
In-Reply-To: <179514@nixpkgs.nixlore.dev>
References: <179514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179514/commits/604a9086940c2f438fdf45e4670e2c49f54539a3
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mirage-console/default.nix       | 14 ++++++--------
 .../ocaml-modules/mirage-console/unix.nix          |  2 +-
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mirage-console/default.nix b/pkgs/development/ocaml-modules/mirage-console/default.nix
index 986084c3f54c..2fcd58973bcd 100644
--- a/pkgs/development/ocaml-modules/mirage-console/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-console/default.nix
@@ -1,21 +1,19 @@
 { lib, fetchurl, buildDunePackage
-, lwt, mirage-device, mirage-flow
+, lwt, mirage-flow
 }:
 
 buildDunePackage rec {
   pname = "mirage-console";
-  version = "4.0.0";
+  version = "5.1.0";
 
-  minimumOCamlVersion = "4.08";
-
-  useDune2 = true;
+  minimalOCamlVersion = "4.08";
 
   src = fetchurl {
-    url = "https://github.com/mirage/mirage-console/releases/download/v${version}/mirage-console-v${version}.tbz";
-    sha256 = "11nwfd4kmmdzkrkhbakdi3cxhk8vi98l17960rgcf85c602gw6vp";
+    url = "https://github.com/mirage/mirage-console/releases/download/v${version}/mirage-console-${version}.tbz";
+    sha256 = "sha256-mjYRisbNOJbYoSuWaGoPueXakmqAwmWh0ATvLLsvpNM=";
   };
 
-  propagatedBuildInputs = [ lwt mirage-device mirage-flow ];
+  propagatedBuildInputs = [ lwt mirage-flow ];
 
   meta = {
     description = "Implementations of Mirage console devices";
diff --git a/pkgs/development/ocaml-modules/mirage-console/unix.nix b/pkgs/development/ocaml-modules/mirage-console/unix.nix
index dea613511a29..634bcc353ad3 100644
--- a/pkgs/development/ocaml-modules/mirage-console/unix.nix
+++ b/pkgs/development/ocaml-modules/mirage-console/unix.nix
@@ -3,7 +3,7 @@
 buildDunePackage {
   pname = "mirage-console-unix";
 
-  inherit (mirage-console) version src useDune2 minimumOCamlVersion;
+  inherit (mirage-console) version src;
 
   propagatedBuildInputs = [
     mirage-console
