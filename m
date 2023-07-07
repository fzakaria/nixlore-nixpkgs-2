From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ocamlPackages.camomile: fix build on darwin
Date: Fri, 07 Jul 2023 17:55:22 +0000
Message-ID: <242103.patch.e003e806d9ca@nixpkgs.nixlore.dev>
In-Reply-To: <242103@nixpkgs.nixlore.dev>
References: <242103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242103/commits/e003e806d9caa1385db1f9d1fd495f364cef7398
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/camomile/default.nix        | 22 +++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/camomile/default.nix b/pkgs/development/ocaml-modules/camomile/default.nix
index 2b98798e8dd1..b724c3977f33 100644
--- a/pkgs/development/ocaml-modules/camomile/default.nix
+++ b/pkgs/development/ocaml-modules/camomile/default.nix
@@ -1,6 +1,12 @@
-{ lib, fetchFromGitHub, nix-update-script
+{ lib
+, stdenv
 , buildDunePackage
-, dune-site, camlp-streams
+, fetchFromGitHub
+, writeScriptBin
+, darwin
+, dune-site
+, camlp-streams
+, nix-update-script
 }:
 
 buildDunePackage rec {
@@ -16,6 +22,18 @@ buildDunePackage rec {
     hash = "sha256-HklX+VPD0Ta3Knv++dBT2rhsDSlDRH90k4Cj1YtWIa8=";
   };
 
+  nativeBuildInputs = lib.optionals stdenv.isDarwin [
+    # libc++abi: terminating with uncaught exception of type SigTool::NotAMachOFileException: std::exception
+    (writeScriptBin "codesign" ''
+      #!${stdenv.shell}
+    '')
+  ];
+
+  propagatedNativeBuildInputs = [
+    # Error: Program codesign not found in the tree or in PATH
+    darwin.sigtool
+  ];
+
   propagatedBuildInputs = [
     dune-site
     camlp-streams
