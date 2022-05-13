From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages_8_13: init tactician
Date: Fri, 13 May 2022 22:10:49 +0000
Message-ID: <172932.patch.ad7560574f54@nixpkgs.nixlore.dev>
In-Reply-To: <172932@nixpkgs.nixlore.dev>
References: <172932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172932/commits/ad7560574f54cf4d4b015a8023c61ca2d57c7906
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/tactician/default.nix         | 105 ++++++++++++++++++
 pkgs/top-level/coq-packages.nix               |   1 +
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/development/coq-modules/tactician/default.nix

diff --git a/pkgs/development/coq-modules/tactician/default.nix b/pkgs/development/coq-modules/tactician/default.nix
new file mode 100644
index 000000000000..f355dcf6dfdf
--- /dev/null
+++ b/pkgs/development/coq-modules/tactician/default.nix
@@ -0,0 +1,105 @@
+{ lib, mkCoqDerivation, coq, fetchFromGitHub, version ? null }:
+
+let
+  tactician-dummy =
+    (with lib; mkCoqDerivation {
+      inherit version;
+      pname = "tactician-dummy";
+      owner = "coq-tactician";
+      defaultVersion = with versions; switch coq.coq-version [
+        { case = "8.13"; out = "8.13"; }
+      ] null;
+      
+      release."8.13".rev = "fd5f81959d069d074b0475699a08e34275ac2f67";
+      release."8.13".sha256 = "sha256-nBTpREC2lwhbsW8u0aHvpXZejFQqr3L3WmIE6CgWbzo=";
+
+      # postPatch = ''
+      #   substituteInPlace Makefile.coq.local --replace \
+      #     '$(if $(COQBIN),$(COQBIN),`coqc -where | xargs dirname | xargs dirname`/bin/)' \
+      #     '$(out)/bin/'
+      #   substituteInPlace Makefile.coq.local --replace 'g++' 'c++' --replace 'gcc' 'cc'
+      # '';
+
+      # configureFlags = [ "--use-opam" ];
+      
+      extraNativeBuildInputs = with coq.ocamlPackages; [ ocaml findlib zarith ];
+      # propagatedBuildInputs = with coq.ocamlPackages; [ ocaml ocamlbuild ];
+
+      preInstall = ''
+        mkdir -p $out/bin
+      '';
+
+      extraInstallFlags = [ "BINDIR=$(out)/bin" ];
+
+      mlPlugin = true;
+      useDune2 = true;
+      
+
+      meta = {
+        description = "A Seamless, Interactive Tactic Learner and Prover for Coq";
+        homepage = "https://coq-tactician.github.io/";
+        license = licenses.lgpl21;
+        maintainers = [ maintainers.siraben ];
+      };
+    }).overrideAttrs (oA: {
+      src = fetchFromGitHub {
+        repo = "coq-tactician-dummy";
+        owner = "coq-tactician";
+        rev = "fd5f81959d069d074b0475699a08e34275ac2f67";
+        sha256 = "sha256-nBTpREC2lwhbsW8u0aHvpXZejFQqr3L3WmIE6CgWbzo=";
+      };
+    });
+in
+(with lib; mkCoqDerivation {
+  inherit version;
+  pname = "tactician";
+  owner = "coq-tactician";
+  defaultVersion = with versions; switch coq.coq-version [
+    { case = "8.13"; out = "8.13"; }
+    { case = "8.12"; out = "8.12"; }
+    { case = "8.11"; out = "8.11"; }
+  ] null;
+  release."8.13".sha256 = "sha256-xzWHcx2u+vn2w+pTfU0fzxrosgqgbUW9jR/X18WQJV0=";
+  release."8.12".sha256 = "sha256:0krsm8qj9lgfbggxv2jhkb03vy2cz63qypnarnl31fdmpykchi4b";
+  release."8.11".sha256 = "sha256:0krsm8qj9lgfbggxv2jhkb03vy2cz63qypnarnl31fdmpykchi4b";
+
+  releaseRev = v: "1.0-beta1-${v}";
+
+  # postPatch = ''
+  #   substituteInPlace Makefile.coq.local --replace \
+  #     '$(if $(COQBIN),$(COQBIN),`coqc -where | xargs dirname | xargs dirname`/bin/)' \
+  #     '$(out)/bin/'
+  #   substituteInPlace Makefile.coq.local --replace 'g++' 'c++' --replace 'gcc' 'cc'
+  # '';
+
+  configureFlags = [
+    "--use-opam"
+  ];
+
+  propagatedBuildInputs = [ tactician-dummy ];
+  
+  extraNativeBuildInputs = with coq.ocamlPackages; [ ocaml findlib zarith ];
+  # propagatedBuildInputs = with coq.ocamlPackages; [ ocaml ocamlbuild ];
+
+  preInstall = ''
+    mkdir -p $out/bin
+  '';
+
+  # mlPlugin = true;
+  useDune2 = true;
+  
+
+  meta = {
+    description = "A Seamless, Interactive Tactic Learner and Prover for Coq";
+    homepage = "https://coq-tactician.github.io/";
+    license = licenses.lgpl21;
+    maintainers = [ maintainers.siraben ];
+  };
+}).overrideAttrs (oA: {
+  src = fetchFromGitHub {
+    repo = "coq-tactician";
+    owner = "coq-tactician";
+    rev = "1.0-beta1-8.13";
+    sha256 = "sha256-xzWHcx2u+vn2w+pTfU0fzxrosgqgbUW9jR/X18WQJV0=";
+  };
+})
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 9c3e666c5b3b..c2e7f21181cd 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -95,6 +95,7 @@ let
       smtcoq = callPackage ../development/coq-modules/smtcoq { };
       stdpp = callPackage ../development/coq-modules/stdpp { };
       StructTact = callPackage ../development/coq-modules/StructTact {};
+      tactician = callPackage ../development/coq-modules/tactician { };
       tlc = callPackage ../development/coq-modules/tlc {};
       topology = callPackage ../development/coq-modules/topology {};
       trakt = callPackage ../development/coq-modules/trakt {};
