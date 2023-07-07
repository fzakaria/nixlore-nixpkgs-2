From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ocamlPackages.camomile: init at 2.0.0
Date: Fri, 07 Jul 2023 17:55:19 +0000
Message-ID: <242103.patch.020795a59cdc@nixpkgs.nixlore.dev>
In-Reply-To: <242103@nixpkgs.nixlore.dev>
References: <242103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242103/commits/020795a59cdc05261a8bbfca7a3967a40bb6d19d
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/camomile/default.nix        | 29 ++++++++-----------
 pkgs/top-level/ocaml-packages.nix             |  1 +
 2 files changed, 13 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/ocaml-modules/camomile/default.nix b/pkgs/development/ocaml-modules/camomile/default.nix
index ea2a65393682..00c1713f8a1b 100644
--- a/pkgs/development/ocaml-modules/camomile/default.nix
+++ b/pkgs/development/ocaml-modules/camomile/default.nix
@@ -1,29 +1,24 @@
-{ lib, fetchFromGitHub, buildDunePackage, ocaml, cppo }:
+{ lib, fetchFromGitHub, buildDunePackage
+, dune-site, camlp-streams
+}:
 
 buildDunePackage rec {
   pname = "camomile";
-  version = "1.0.2";
+  version = "2.0.0";
 
-  useDune2 = true;
+  minimalOCamlVersion = "4.13";
 
   src = fetchFromGitHub {
-    owner = "yoriyuki";
+    owner = "ocaml-community";
     repo = pname;
-    rev = version;
-    sha256 = "00i910qjv6bpk0nkafp5fg97isqas0bwjf7m6rz11rsxilpalzad";
+    rev = "v${version}";
+    hash = "sha256-HklX+VPD0Ta3Knv++dBT2rhsDSlDRH90k4Cj1YtWIa8=";
   };
 
-  nativeBuildInputs = [ cppo ];
-
-  configurePhase = ''
-    runHook preConfigure
-    ocaml configure.ml --share $out/share/camomile
-    runHook postConfigure
-  '';
-
-  postInstall = ''
-    echo "version = \"${version}\"" >> $out/lib/ocaml/${ocaml.version}/site-lib/camomile/META
-  '';
+  propagatedBuildInputs = [
+    dune-site
+    camlp-streams
+  ];
 
   meta = {
     inherit (src.meta) homepage;
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index bab8e0189b85..8a73c34d97c1 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -151,6 +151,7 @@ let
       if lib.versionOlder "4.02" ocaml.version
       then callPackage ../development/ocaml-modules/camomile/1.0.2.nix { }
       else callPackage ../development/ocaml-modules/camomile/0.8.5.nix { };
+    camomile = callPackage ../development/ocaml-modules/camomile { };
 
     caqti = callPackage ../development/ocaml-modules/caqti { };
 
