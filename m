From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.pipebang: remove at 113.00.00
Date: Tue, 18 Oct 2022 11:34:23 +0000
Message-ID: <196578.patch.e691ca164ad8@nixpkgs.nixlore.dev>
In-Reply-To: <196578@nixpkgs.nixlore.dev>
References: <196578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196578/commits/e691ca164ad84de4965029992941a9a25be6314b
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/pipebang/default.nix        | 26 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 --
 2 files changed, 28 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/pipebang/default.nix

diff --git a/pkgs/development/ocaml-modules/pipebang/default.nix b/pkgs/development/ocaml-modules/pipebang/default.nix
deleted file mode 100644
index e2bd4d3ec5c8..000000000000
--- a/pkgs/development/ocaml-modules/pipebang/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, buildOcaml, fetchFromGitHub, camlp4 }:
-
-buildOcaml rec {
-  pname = "pipebang";
-  version = "113.00.00";
-
-  minimumSupportedOcamlVersion = "4.00";
-
-  src = fetchFromGitHub {
-    owner = "janestreet";
-    repo = "pipebang";
-    rev = version;
-    sha256 = "sha256-9A3X/ciL5HtuKQ5awS+hDDBLL5ytOr12wHsmJLNRn+Q=";
-  };
-
-  strictDeps = true;
-
-  propagatedBuildInputs = [ camlp4 ];
-
-  meta = with lib; {
-    homepage = "https://github.com/janestreet/pipebang";
-    description = "Syntax extension to transform x |! f into f x";
-    license = licenses.asl20;
-    maintainers = [ maintainers.ericbmerritt ];
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b9ff9d1f2090..b6b2d749d369 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1274,8 +1274,6 @@ let
 
     parany = callPackage ../development/ocaml-modules/parany { };
 
-    pipebang = callPackage ../development/ocaml-modules/pipebang { };
-
     portaudio = callPackage ../development/ocaml-modules/portaudio {
       inherit (pkgs) portaudio;
     };
