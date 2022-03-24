From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/46] ocamlPackages.mirage-clock: 3.1.0 -> 4.2.0
Date: Thu, 24 Mar 2022 17:37:20 +0000
Message-ID: <165661.patch.1611b9417adc@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/1611b9417adcdae4b41bf0ccc8120d34316dc9d8
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mirage-clock/default.nix    |  8 +++----
 .../mirage-clock/freestanding.nix             | 23 -------------------
 .../ocaml-modules/mirage-clock/solo5.nix      | 23 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +-
 4 files changed, 28 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/mirage-clock/freestanding.nix
 create mode 100644 pkgs/development/ocaml-modules/mirage-clock/solo5.nix

diff --git a/pkgs/development/ocaml-modules/mirage-clock/default.nix b/pkgs/development/ocaml-modules/mirage-clock/default.nix
index de8cfd311e54..da428a7486ce 100644
--- a/pkgs/development/ocaml-modules/mirage-clock/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-clock/default.nix
@@ -2,15 +2,15 @@
 
 buildDunePackage rec {
   pname = "mirage-clock";
-  version = "3.1.0";
+  version = "4.2.0";
 
   useDune2 = true;
 
-  minimumOCamlVersion = "4.06";
+  minimumOCamlVersion = "4.08";
 
   src = fetchurl {
-    url = "https://github.com/mirage/mirage-clock/releases/download/v${version}/mirage-clock-v${version}.tbz";
-    sha256 = "0cqa07aqkamw0dvis1fl46brvk81zvb92iy5076ik62gv9n5a0mn";
+    url = "https://github.com/mirage/mirage-clock/releases/download/v${version}/mirage-clock-${version}.tbz";
+    sha256 = "sha256-+hfRXVviPHm6dB9ffLiO1xEt4WpEEM6oHHG5gIaImEc=";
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
index 000000000000..15563e1c4f8c
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-clock/solo5.nix
@@ -0,0 +1,23 @@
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
+    useDune2
+    minimumOCamlVersion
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
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 9fcdfe773f61..801dece29e98 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -842,7 +842,7 @@ let
 
     mirage-clock = callPackage ../development/ocaml-modules/mirage-clock { };
 
-    mirage-clock-freestanding = callPackage ../development/ocaml-modules/mirage-clock/freestanding.nix { };
+    mirage-clock-solo5 = callPackage ../development/ocaml-modules/mirage-clock/solo5.nix { };
 
     mirage-clock-unix = callPackage ../development/ocaml-modules/mirage-clock/unix.nix { };
 
