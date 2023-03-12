From: "Gabriel Dougherty" <contact@gabrieldougherty.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-ng.ocamlPackages_5_0: add aliases and add package set to Hydra
Date: Sun, 12 Mar 2023 20:55:18 +0000
Message-ID: <220894.patch.4ce92795035c@nixpkgs.nixlore.dev>
In-Reply-To: <220894@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894/commits/4ce92795035c55bbd86205e781adb43f69912640
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix   | 12 ++++++++++--
 pkgs/top-level/ocaml-packages.nix |  3 +++
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ecd3ce9900a8..88bb1893eae2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15614,9 +15614,17 @@ with pkgs;
   };
 
   ocaml-ng = callPackage ./ocaml-packages.nix { };
-  ocaml = ocamlPackages.ocaml;
 
-  ocamlPackages = recurseIntoAttrs ocaml-ng.ocamlPackages;
+  # Ocaml package sets
+  ocamlPackages_4_14 = recurseIntoAttrs ocaml-ng.ocamlPackages_4_14;
+  ocamlPackages_5_0 = recurseIntoAttrs ocaml-ng.ocamlPackages_5_0;
+  ocamlPackages_4 = ocamlPackages_4_14;
+  ocamlPackages_5 = ocamlPackages_5_0;
+  ocamlPackages = ocamlPackages_4_14;
+
+  ocaml = ocamlPackages.ocaml;
+  ocaml_4 = ocamlPackages_4.ocaml;
+  ocaml_5 = ocamlPackages_5.ocaml;
 
   ocaml-crunch = ocamlPackages.crunch.bin;
 
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 4015e0013201..b87bc7f4e96d 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1700,6 +1700,9 @@ in let inherit (pkgs) callPackage; in rec
   ocamlPackages_5_0 = mkOcamlPackages (callPackage ../development/compilers/ocaml/5.0.nix { });
 
   ocamlPackages_latest = ocamlPackages_5_0;
+  ocamlPackages_4 = ocamlPackages_4_14;
+  ocamlPackages_5 = ocamlPackages_5_0;
+
 
   ocamlPackages = ocamlPackages_4_14;
 
