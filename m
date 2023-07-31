From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.mirage-clock:_3.1.0_=E2=86=92_4.2.0?=
Date: Mon, 31 Jul 2023 04:40:54 +0000
Message-ID: <246295.patch.aef873046477@nixpkgs.nixlore.dev>
In-Reply-To: <246295@nixpkgs.nixlore.dev>
References: <246295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246295/commits/aef873046477669bc6b3f55ba0a79f77f2713409
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mirage-clock/default.nix    | 10 ++++----
 .../mirage-clock/freestanding.nix             | 23 -------------------
 .../ocaml-modules/mirage-clock/solo5.nix      | 21 +++++++++++++++++
 .../ocaml-modules/mirage-clock/unix.nix       |  2 +-
 pkgs/top-level/ocaml-packages.nix             |  2 +-
 5 files changed, 27 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/mirage-clock/freestanding.nix
 create mode 100644 pkgs/development/ocaml-modules/mirage-clock/solo5.nix

diff --git a/pkgs/development/ocaml-modules/mirage-clock/default.nix b/pkgs/development/ocaml-modules/mirage-clock/default.nix
index de8cfd311e54..a436f0b59c07 100644
--- a/pkgs/development/ocaml-modules/mirage-clock/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-clock/default.nix
@@ -2,15 +2,13 @@
 
 buildDunePackage rec {
   pname = "mirage-clock";
-  version = "3.1.0";
+  version = "4.2.0";
 
-  useDune2 = true;
-
-  minimumOCamlVersion = "4.06";
+  minimalOCamlVersion = "4.06";
 
   src = fetchurl {
-    url = "https://github.com/mirage/mirage-clock/releases/download/v${version}/mirage-clock-v${version}.tbz";
-    sha256 = "0cqa07aqkamw0dvis1fl46brvk81zvb92iy5076ik62gv9n5a0mn";
+    url = "https://github.com/mirage/mirage-clock/releases/download/v${version}/mirage-clock-${version}.tbz";
+    hash = "sha256-+hfRXVviPHm6dB9ffLiO1xEt4WpEEM6oHHG5gIaImEc=";
   };
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/mirage-clock/freestanding.nix b/pkgs/development/ocaml-modules/mirage-clock/freestanding.nix
deleted file mode 100644
index ef278f1cd25b..000000000000
--- a/pkgs/development/ocaml-modules/mirage-clock/freestanding.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib
-, buildDunePackage
-, mirage-clock
-}:
-
-buildDunePackage {
-  pname = "mirage-clock-freestanding";
-
-  inherit (mirage-clock)
-    version
-    src
-    useDune2
-    minimumOCamlVersion
-    ;
-
-  propagatedBuildInputs = [
-    mirage-clock
-  ];
-
-  meta = mirage-clock.meta // {
-    description = "Paravirtual implementation of the MirageOS Clock interface";
-  };
-}
diff --git a/pkgs/development/ocaml-modules/mirage-clock/solo5.nix b/pkgs/development/ocaml-modules/mirage-clock/solo5.nix
new file mode 100644
index 000000000000..d787c08e1bb0
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-clock/solo5.nix
@@ -0,0 +1,21 @@
+{ lib
+, buildDunePackage
+, mirage-clock
+}:
+
+buildDunePackage {
+  pname = "mirage-clock-solo5";
+
+  inherit (mirage-clock)
+    version
+    src
+    ;
+
+  propagatedBuildInputs = [
+    mirage-clock
+  ];
+
+  meta = mirage-clock.meta // {
+    description = "Paravirtual implementation of the MirageOS Clock interface";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/mirage-clock/unix.nix b/pkgs/development/ocaml-modules/mirage-clock/unix.nix
index 355cffaaa157..6489a4d2566b 100644
--- a/pkgs/development/ocaml-modules/mirage-clock/unix.nix
+++ b/pkgs/development/ocaml-modules/mirage-clock/unix.nix
@@ -3,7 +3,7 @@
 buildDunePackage {
   pname = "mirage-clock-unix";
 
-  inherit (mirage-clock) version useDune2 src;
+  inherit (mirage-clock) version src;
 
   buildInputs = [ dune-configurator ];
 
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 85c79981cc00..58ab85c85bbb 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1000,7 +1000,7 @@ let
 
     mirage-clock = callPackage ../development/ocaml-modules/mirage-clock { };
 
-    mirage-clock-freestanding = callPackage ../development/ocaml-modules/mirage-clock/freestanding.nix { };
+    mirage-clock-solo5 = callPackage ../development/ocaml-modules/mirage-clock/solo5.nix { };
 
     mirage-clock-unix = callPackage ../development/ocaml-modules/mirage-clock/unix.nix { };
 
