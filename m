From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_soupault:_4.4.0_=E2=86=92_4.5.0?=
Date: Tue, 11 Apr 2023 12:16:45 +0000
Message-ID: <225735.patch.d0329be29789@nixpkgs.nixlore.dev>
In-Reply-To: <225735@nixpkgs.nixlore.dev>
References: <225735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225735/commits/d0329be29789087ce9b7c4ea1a3c5c091d195166
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried `ocaml-ng.ocamlPackages_5_0` but it doesn’t seem Nixpkgs is
quite ready for it.

CHANGELOG: https://codeberg.org/PataphysicalSociety/soupault/src/tag/4.5.0/CHANGELOG.md
---
 .../typesetting/soupault/camomile-2_0_0.nix   | 31 +++++++++++++++++++
 pkgs/tools/typesetting/soupault/default.nix   | 30 ++++++++++++------
 2 files changed, 52 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/tools/typesetting/soupault/camomile-2_0_0.nix

diff --git a/pkgs/tools/typesetting/soupault/camomile-2_0_0.nix b/pkgs/tools/typesetting/soupault/camomile-2_0_0.nix
new file mode 100644
index 000000000000..a80c18d71645
--- /dev/null
+++ b/pkgs/tools/typesetting/soupault/camomile-2_0_0.nix
@@ -0,0 +1,31 @@
+{ lib
+, ocamlPackages
+, fetchFromGitHub
+}:
+
+# There was little interest in upstreaming this package as a whole, at
+# least for now. See Microsoft GitHub Issue:
+# https://github.com/NixOS/nixpkgs/issues/224318
+
+ocamlPackages.buildDunePackage rec {
+  pname = "camomile";
+  version = "2.0.0";
+
+  duneVersion = "3";
+
+  src = fetchFromGitHub {
+    owner = "savonet";
+    repo = "Camomile";
+    rev = "v${version}";
+    sha256 = "sha256-HklX+VPD0Ta3Knv++dBT2rhsDSlDRH90k4Cj1YtWIa8=";
+  };
+
+  buildInputs = with ocamlPackages; [
+    camlp-streams
+    dune-site
+  ];
+
+  meta = {
+    license = lib.licenses.lgpl21;
+  };
+}
diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
index 3c3b736bf2c6..e5dc70793cb6 100644
--- a/pkgs/tools/typesetting/soupault/default.nix
+++ b/pkgs/tools/typesetting/soupault/default.nix
@@ -3,15 +3,13 @@
 , ocamlPackages
 , soupault
 , testers
+  # needed while overriding packages
+, fetchFromGitHub
 }:
 
-let
+ocamlPackages.buildDunePackage rec {
   pname = "soupault";
-
-  version = "4.4.0";
-in
-ocamlPackages.buildDunePackage {
-  inherit pname version;
+  version = "4.5.0";
 
   minimalOCamlVersion = "4.13";
 
@@ -22,19 +20,33 @@ ocamlPackages.buildDunePackage {
     owner = "PataphysicalSociety";
     repo = pname;
     rev = version;
-    sha256 = "sha256-M4gaPxBxQ1Bk2C3BwvobYHyaWKIZgQ6buZ6S5wBlvPg=";
+    sha256 = "sha256-LrDP3IX+UARUN98O8yP7lbyWGg2JT7+MtJumW00IiYw=";
   };
 
   buildInputs = with ocamlPackages; [
     base64
-    camomile
+    camlp-streams
+    (callPackage ./camomile-2_0_0.nix { })
     containers
     digestif
+    dune-site
     ezjsonm
     fileutils
     fmt
     jingoo
-    lambdasoup
+    # remove when merged: https://github.com/NixOS/nixpkgs/pull/230755
+    (lambdasoup.overrideAttrs (old: rec {
+      version = "1.0.0";
+      buildInputs = (old.buildInputs or [ ]) ++ (with ocamlPackages; [
+        camlp-streams
+      ]);
+      src = fetchFromGitHub {
+        owner = "aantron";
+        repo = "lambdasoup";
+        rev = version;
+        sha256 = "sha256-PZkhN5vkkLu8A3gYrh5O+nq9wFtig0Q4qD8zLGUGTRI=";
+      };
+    }))
     lua-ml
     logs
     markup
