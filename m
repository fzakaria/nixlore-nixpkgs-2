From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.pa_bench: remove at 113.00.00
Date: Tue, 14 Dec 2021 08:41:38 +0000
Message-ID: <150649.patch.352cdadc8440@nixpkgs.nixlore.dev>
In-Reply-To: <150649@nixpkgs.nixlore.dev>
References: <150649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150649/commits/352cdadc84402fc82098ccad8d7355d87f58da68
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a legacy package for OCaml ≤ 4.02

(cherry picked from commit 0a63a4bb878759f928a4495a26fc5eebedeb8790)
---
 .../ocaml-modules/pa_bench/default.nix        | 23 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 --
 2 files changed, 25 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/pa_bench/default.nix

diff --git a/pkgs/development/ocaml-modules/pa_bench/default.nix b/pkgs/development/ocaml-modules/pa_bench/default.nix
deleted file mode 100644
index a2de553961a4..000000000000
--- a/pkgs/development/ocaml-modules/pa_bench/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{lib, buildOcaml, fetchurl, type_conv, pa_ounit}:
-
-buildOcaml rec {
-  pname = "pa_bench";
-  version = "113.00.00";
-
-  minimumSupportedOcamlVersion = "4.00";
-
-  src = fetchurl {
-    url = "https://github.com/janestreet/pa_bench/archive/${version}.tar.gz";
-    sha256 = "1cd6291gdnk6h8ziclg6x3if8z5xy67nfz9gx8sx4k2cwv0j29k5";
-  };
-
-  buildInputs = [ pa_ounit ];
-  propagatedBuildInputs = [ type_conv ];
-
-  meta = with lib; {
-    homepage = "https://github.com/janestreet/pa_bench";
-    description = "Syntax extension for inline benchmarks";
-    license = licenses.asl20;
-    maintainers = [ maintainers.ericbmerritt ];
-  };
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5e89d1d03ecd..4821a18d6eee 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1132,8 +1132,6 @@ let
 
     pa_ounit = callPackage ../development/ocaml-modules/pa_ounit { };
 
-    pa_bench = callPackage ../development/ocaml-modules/pa_bench { };
-
     parany = callPackage ../development/ocaml-modules/parany { };
 
     pipebang = callPackage ../development/ocaml-modules/pipebang { };
