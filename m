From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/46] ocamlPackages.mimic: 0.0.4 -> 0.0.5
Date: Thu, 24 Mar 2022 17:37:18 +0000
Message-ID: <165661.patch.f127fc6dbf7b@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661/commits/f127fc6dbf7bbe09ffa4841f7d4eedd7e680ad61
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mimic/default.nix           |  4 ++--
 .../ocaml-modules/mimic/happy-eyeballs.nix    | 24 +++++++++++++++++++
 2 files changed, 26 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/mimic/happy-eyeballs.nix

diff --git a/pkgs/development/ocaml-modules/mimic/default.nix b/pkgs/development/ocaml-modules/mimic/default.nix
index 348a1b39cdd4..9aef505a0611 100644
--- a/pkgs/development/ocaml-modules/mimic/default.nix
+++ b/pkgs/development/ocaml-modules/mimic/default.nix
@@ -5,13 +5,13 @@
 
 buildDunePackage rec {
   pname = "mimic";
-  version = "0.0.4";
+  version = "0.0.5";
 
   minimalOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/dinosaure/mimic/releases/download/${version}/mimic-${version}.tbz";
-    sha256 = "sha256-1Wb2xufgGKp3FJ+FYjK45i9B5+HohdPX+w9Sw0ph5JY=";
+    sha256 = "sha256-3qFjttVLgXKHOsr71550z7aVBcHPYzwdFeMpwHgWPa0=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/mimic/happy-eyeballs.nix b/pkgs/development/ocaml-modules/mimic/happy-eyeballs.nix
new file mode 100644
index 000000000000..8521cceae2bf
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mimic/happy-eyeballs.nix
@@ -0,0 +1,24 @@
+{ lib, buildDunePackage, mimic, happy-eyeballs-mirage
+}:
+
+buildDunePackage {
+  pname = "mimic-happy-eyeballs";
+
+  inherit (mimic) src version;
+
+  minimumOCamlVersion = "4.08";
+
+  strictDeps = true;
+
+  buildInputs = [
+    mimic
+    happy-eyeballs-mirage
+  ];
+  doCheck = false;
+
+  meta = {
+    description = "A happy-eyeballs integration into mimic";
+    maintainers = [ lib.maintainers.ulrikstrid ];
+    inherit (mimic.meta) license homepage;
+  };
+}
