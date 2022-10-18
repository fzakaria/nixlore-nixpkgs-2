From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.herelib: remove at 112.35.00
Date: Tue, 18 Oct 2022 11:34:24 +0000
Message-ID: <196578.patch.5266491db3bc@nixpkgs.nixlore.dev>
In-Reply-To: <196578@nixpkgs.nixlore.dev>
References: <196578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196578/commits/5266491db3bc5d2dd987be79bb191a8f5b4254b4
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/herelib/default.nix         | 26 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 --
 2 files changed, 28 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/herelib/default.nix

diff --git a/pkgs/development/ocaml-modules/herelib/default.nix b/pkgs/development/ocaml-modules/herelib/default.nix
deleted file mode 100644
index f9267ede60ae..000000000000
--- a/pkgs/development/ocaml-modules/herelib/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, buildOcaml, fetchFromGitHub, camlp4 }:
-
-buildOcaml rec {
-  version = "112.35.00";
-  pname = "herelib";
-
-  minimumSupportedOcamlVersion = "4.00";
-
-  src = fetchFromGitHub {
-    owner = "janestreet";
-    repo = "herelib";
-    rev = version;
-    sha256 = "sha256-EuMhHu2na3lcpsJ1wMVOgBr6VKndlonq8jgAW01eelI=";
-  };
-
-  strictDeps = true;
-
-  buildInputs = [ camlp4 ];
-
-  meta = with lib; {
-    homepage = "https://github.com/janestreet/herelib";
-    description = "Syntax extension for inserting the current location";
-    license = licenses.asl20;
-    maintainers = [ maintainers.ericbmerritt ];
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b6b2d749d369..e61b8e348e31 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -529,8 +529,6 @@ let
 
     hashcons = callPackage ../development/ocaml-modules/hashcons { };
 
-    herelib = callPackage ../development/ocaml-modules/herelib { };
-
     hidapi = callPackage ../development/ocaml-modules/hidapi { };
 
     higlo = callPackage ../development/ocaml-modules/higlo { };
