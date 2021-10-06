From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_coq2html:_1.2_=E2=86=92_1.3?=
Date: Wed, 06 Oct 2021 20:01:57 +0000
Message-ID: <140798.patch.f9c13e1dea55@nixpkgs.nixlore.dev>
In-Reply-To: <140798@nixpkgs.nixlore.dev>
References: <140798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140798/commits/f9c13e1dea5545dcc2af49cca05d8f2ec02b2cfc
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/coq2html/default.nix        | 36 -------------------
 pkgs/tools/typesetting/coq2html/default.nix   | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 37 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/coq2html/default.nix
 create mode 100644 pkgs/tools/typesetting/coq2html/default.nix

diff --git a/pkgs/applications/science/logic/coq2html/default.nix b/pkgs/applications/science/logic/coq2html/default.nix
deleted file mode 100644
index 393b84640805..000000000000
--- a/pkgs/applications/science/logic/coq2html/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, ocaml }:
-
-stdenv.mkDerivation  rec {
-  pname = "coq2html";
-  version = "1.2";
-
-  src = fetchFromGitHub {
-    owner = "xavierleroy";
-    repo = "coq2html";
-    rev = "v${version}";
-    sha256 = "sha256-ty/6A3wivjDCrmlZAcZyaIwQQ+vPBJm9MhtW6nZcV3s=";
-  };
-
-  nativeBuildInputs = [ ocaml ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp coq2html $out/bin
-  '';
-
-  meta = with lib; {
-    description = "HTML documentation generator for Coq source files";
-    longDescription = ''
-      coq2html is an HTML documentation generator for Coq source files. It is
-      an alternative to the standard coqdoc documentation generator
-      distributed along with Coq. The major feature of coq2html is its ability
-      to fold proof scripts: in the generated HTML, proof scripts are
-      initially hidden, but can be revealed one by one by clicking on the
-      "Proof" keyword.
-    '';
-    homepage = "https://github.com/xavierleroy/coq2html";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ jwiegley siraben ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/tools/typesetting/coq2html/default.nix b/pkgs/tools/typesetting/coq2html/default.nix
new file mode 100644
index 000000000000..924eea3c0a86
--- /dev/null
+++ b/pkgs/tools/typesetting/coq2html/default.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, fetchFromGitHub, ocaml }:
+
+stdenv.mkDerivation  rec {
+  pname = "coq2html";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "xavierleroy";
+    repo = "coq2html";
+    rev = "v${version}";
+    sha256 = "sha256:1ad825yifn518wk1c2y2ji10q3m468r8ajjgw2nzzy7d608nx7yq";
+  };
+
+  nativeBuildInputs = [ ocaml ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp coq2html $out/bin
+  '';
+
+  meta = with lib; {
+    description = "HTML documentation generator for Coq source files";
+    longDescription = ''
+      coq2html is an HTML documentation generator for Coq source files. It is
+      an alternative to the standard coqdoc documentation generator
+      distributed along with Coq. The major feature of coq2html is its ability
+      to fold proof scripts: in the generated HTML, proof scripts are
+      initially hidden, but can be revealed one by one by clicking on the
+      "Proof" keyword.
+    '';
+    homepage = "https://github.com/xavierleroy/coq2html";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ jwiegley siraben ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c542955a6c7..5e337d3808be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30961,7 +30961,7 @@ with pkgs;
     coqPackages      coq
   ;
 
-  coq2html = callPackage ../applications/science/logic/coq2html { };
+  coq2html = callPackage ../tools/typesetting/coq2html { };
 
   cryptoverif = callPackage ../applications/science/logic/cryptoverif { };
 
