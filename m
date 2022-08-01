From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/68] ocamlPackages.mimic: 0.0.4 -> 0.0.5 ocamlPackages.mimic-happy-eyeballs: init at 0.0.5
Date: Mon, 01 Aug 2022 01:26:30 +0000
Message-ID: <184394.patch.090ad1611777@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/090ad1611777a8440b8ceb5c91ab71f44bb3d26f
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mimic/default.nix           |  4 ++--
 .../ocaml-modules/mimic/happy-eyeballs.nix    | 21 +++++++++++++++++++
 2 files changed, 23 insertions(+), 2 deletions(-)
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
index 000000000000..e27ee33bcfb8
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mimic/happy-eyeballs.nix
@@ -0,0 +1,21 @@
+{ lib, buildDunePackage, mimic, happy-eyeballs-mirage }:
+
+buildDunePackage rec {
+  pname = "mimic-happy-eyeballs";
+  minimalOCamlVersion = "4.08";
+
+  inherit (mimic) version src;
+
+
+  propagatedBuildInputs = [
+    mimic
+    happy-eyeballs-mirage
+  ];
+
+  meta = with lib; {
+    description = "A happy-eyeballs integration into mimic";
+    license = licenses.isc;
+    homepage = "https://github.com/mirage/ocaml-git";
+    maintainers = [ maintainers.sternenseemann ];
+  };
+}
