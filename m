From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] ocamlPackages.irmin-mem: remove at 2.2.0
Date: Wed, 20 Jan 2021 16:22:20 +0000
Message-ID: <110184.patch.7cb638d87786@nixpkgs.nixlore.dev>
In-Reply-To: <110184@nixpkgs.nixlore.dev>
References: <110184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110184/commits/7cb638d8778686f03416131ee2e921c2f8ea6f1c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaced by irmin.mem contained in ocamlPackages.irmin >= 2.4.0
---
 pkgs/development/ocaml-modules/irmin/mem.nix | 21 --------------------
 pkgs/top-level/ocaml-packages.nix            |  2 --
 2 files changed, 23 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/irmin/mem.nix

diff --git a/pkgs/development/ocaml-modules/irmin/mem.nix b/pkgs/development/ocaml-modules/irmin/mem.nix
deleted file mode 100644
index 1b8947849a92..000000000000
--- a/pkgs/development/ocaml-modules/irmin/mem.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, buildDunePackage, irmin, irmin-test }:
-
-buildDunePackage rec {
-
-  pname = "irmin-mem";
-
-  inherit (irmin) version src;
-
-  useDune2 = true;
-
-  propagatedBuildInputs = [ irmin ];
-
-  checkInputs = lib.optional doCheck irmin-test;
-
-  doCheck = true;
-
-  meta = irmin.meta // {
-    description = "Generic in-memory Irmin stores";
-  };
-
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 34a33e069000..64dc0ffb17c5 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -476,8 +476,6 @@ let
 
     irmin-http = callPackage ../development/ocaml-modules/irmin/http.nix { };
 
-    irmin-mem = callPackage ../development/ocaml-modules/irmin/mem.nix { };
-
     irmin-pack = callPackage ../development/ocaml-modules/irmin/pack.nix { };
 
     irmin-test = callPackage ../development/ocaml-modules/irmin/test.nix { };
