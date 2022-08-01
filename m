From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/68] ocamlPackages.mirage-clock: 3.1.0 -> 4.2.0 ocamlPackages.mirage-clock-freestanding: renable to mirage-clock-solo5
Date: Mon, 01 Aug 2022 01:26:32 +0000
Message-ID: <184394.patch.5cf4835b02bd@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/5cf4835b02bd9fede520b75238ddd9ac41eb7b54
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mirage-clock/default.nix    |  6 ++---
 .../mirage-clock/freestanding.nix             | 23 -------------------
 .../ocaml-modules/mirage-clock/solo5.nix      | 23 +++++++++++++++++++
 3 files changed, 26 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/mirage-clock/freestanding.nix
 create mode 100644 pkgs/development/ocaml-modules/mirage-clock/solo5.nix

diff --git a/pkgs/development/ocaml-modules/mirage-clock/default.nix b/pkgs/development/ocaml-modules/mirage-clock/default.nix
index de8cfd311e54..f6f3f7afb3ea 100644
--- a/pkgs/development/ocaml-modules/mirage-clock/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-clock/default.nix
@@ -2,15 +2,15 @@
 
 buildDunePackage rec {
   pname = "mirage-clock";
-  version = "3.1.0";
+  version = "4.2.0";
 
   useDune2 = true;
 
   minimumOCamlVersion = "4.06";
 
   src = fetchurl {
-    url = "https://github.com/mirage/mirage-clock/releases/download/v${version}/mirage-clock-v${version}.tbz";
-    sha256 = "0cqa07aqkamw0dvis1fl46brvk81zvb92iy5076ik62gv9n5a0mn";
+    url = "https://github.com/mirage/mirage-clock/releases/download/v${version}/mirage-clock-${version}.tbz";
+    sha256 = "0iwqi2381fbi3jlcw424dbhjs4fpisw7qpqzfjx7jg72bdfx25zs";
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
