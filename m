From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headache: move from ocamlPackages to top-level
Date: Wed, 07 Jun 2023 12:55:40 +0000
Message-ID: <236449.patch.b4b2ecb5bc52@nixpkgs.nixlore.dev>
In-Reply-To: <236449@nixpkgs.nixlore.dev>
References: <236449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236449/commits/b4b2ecb5bc5219c7f46ac953d432544c9330bd10
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/headache/default.nix        | 24 -----------------
 pkgs/development/tools/headache/default.nix   | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/ocaml-packages.nix             |  2 --
 4 files changed, 28 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/headache/default.nix
 create mode 100644 pkgs/development/tools/headache/default.nix

diff --git a/pkgs/development/ocaml-modules/headache/default.nix b/pkgs/development/ocaml-modules/headache/default.nix
deleted file mode 100644
index cb36d87f87f0..000000000000
--- a/pkgs/development/ocaml-modules/headache/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, buildDunePackage, fetchFromGitHub, camomile }:
-
-buildDunePackage rec {
-  pname = "headache";
-  version = "1.06";
-
-  src = fetchFromGitHub {
-    owner = "frama-c";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-BA7u09MKYMyspFX8AcAkDVA6UUG5DKAdbIDdt+b3Fc4=";
-  };
-
-  duneVersion = "3";
-
-  propagatedBuildInputs = [ camomile ];
-
-  meta = with lib; {
-    homepage = "https://github.com/frama-c/${pname}";
-    description = "Lightweight tool for managing headers in source code files";
-    license = licenses.lgpl2Plus;
-    maintainers = with maintainers; [ niols ];
-  };
-}
diff --git a/pkgs/development/tools/headache/default.nix b/pkgs/development/tools/headache/default.nix
new file mode 100644
index 000000000000..f156c5950b04
--- /dev/null
+++ b/pkgs/development/tools/headache/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchFromGitHub, ocamlPackages }:
+
+with ocamlPackages;
+
+buildDunePackage rec {
+  pname = "headache";
+  version = "1.06";
+
+  src = fetchFromGitHub {
+    owner = "frama-c";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-BA7u09MKYMyspFX8AcAkDVA6UUG5DKAdbIDdt+b3Fc4=";
+  };
+
+  duneVersion = "3";
+
+  propagatedBuildInputs = [ camomile ];
+
+  meta = with lib; {
+    homepage = "https://github.com/frama-c/${pname}";
+    description = "Lightweight tool for managing headers in source code files";
+    license = licenses.lgpl2Plus;
+    maintainers = with maintainers; [ niols ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3910ce14f9c..7465d43d975b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5193,6 +5193,8 @@ with pkgs;
 
   hdate = callPackage ../applications/misc/hdate { };
 
+  headache = callPackage ../development/tools/headache { };
+
   heatseeker = callPackage ../tools/misc/heatseeker { };
 
   hebcal = callPackage ../tools/misc/hebcal { };
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index d9ff56ca05aa..768e5110f347 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -628,8 +628,6 @@ let
 
     hashcons = callPackage ../development/ocaml-modules/hashcons { };
 
-    headache = callPackage ../development/ocaml-modules/headache { };
-
     hex = callPackage ../development/ocaml-modules/hex { };
 
     hidapi = callPackage ../development/ocaml-modules/hidapi { };
