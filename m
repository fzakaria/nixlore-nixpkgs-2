From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.noise: remove at 0.2.0
Date: Fri, 08 Jul 2022 16:30:29 +0000
Message-ID: <180742.patch.3db903f024f5@nixpkgs.nixlore.dev>
In-Reply-To: <180742@nixpkgs.nixlore.dev>
References: <180742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180742/commits/3db903f024f59a1e64aeca6347896456cd045690
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/noise/default.nix           | 60 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 -
 2 files changed, 62 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/noise/default.nix

diff --git a/pkgs/development/ocaml-modules/noise/default.nix b/pkgs/development/ocaml-modules/noise/default.nix
deleted file mode 100644
index 59ca274c88dc..000000000000
--- a/pkgs/development/ocaml-modules/noise/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ lib
-, buildDunePackage
-, fetchurl
-
-, callipyge
-, chacha
-, digestif
-, hex
-, lwt
-, lwt_ppx
-, nocrypto
-, ounit
-, ppxlib
-, ppx_let
-, ppx_deriving
-, ppx_deriving_yojson
-}:
-
-buildDunePackage rec {
-  pname = "noise";
-  version = "0.2.0";
-
-  src = fetchurl {
-    url = "https://github.com/emillon/ocaml-noise/releases/download/v${version}/${pname}-v${version}.tbz";
-    sha256 = "sha256-fe3pT7fsuF2hCvXpInsRg6OvARs/eAh1Un454s1osDs=";
-  };
-
-  useDune2 = true;
-
-  minimumOCamlVersion = "4.04";
-
-  nativeBuildInputs = [
-    ppxlib
-    ppx_deriving
-    ppx_let
-  ];
-
-  propagatedBuildInputs = [
-    callipyge
-    chacha
-    digestif
-    hex
-    nocrypto
-  ];
-
-  doCheck = true;
-  checkInputs = [
-    lwt
-    lwt_ppx
-    ounit
-    ppx_deriving_yojson
-  ];
-
-  meta = {
-    homepage = "https://github.com/emillon/ocaml-noise";
-    description = "OCaml implementation of the Noise Protocol Framework";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ fufexan ];
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index bc315c0675b7..75719cf6b59b 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -923,8 +923,6 @@ let
 
     nocrypto =  callPackage ../development/ocaml-modules/nocrypto { };
 
-    noise = callPackage ../development/ocaml-modules/noise { };
-
     nonstd =  callPackage ../development/ocaml-modules/nonstd { };
 
     notty = callPackage ../development/ocaml-modules/notty { };
