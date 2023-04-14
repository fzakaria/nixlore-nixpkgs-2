From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.coqhammer: split and bump
Date: Fri, 14 Apr 2023 14:25:49 +0000
Message-ID: <226161.patch.f4e63991ac08@nixpkgs.nixlore.dev>
In-Reply-To: <226161@nixpkgs.nixlore.dev>
References: <226161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226161/commits/f4e63991ac08e578cf3c2a955264300e4a585e2c
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We split coqhammer into coqhammer and coqhammer-tactics just like the
underlying opam packages. In the process we remove the package for Coq
versions < 8.12. The supported versions can all be built using Dune.

Signed-off-by: Ali Caglayan <alizter@gmail.com>
---
 .../coq-modules/coqhammer-tactics/default.nix | 58 +++++++++++++++
 .../coq-modules/coqhammer/default.nix         | 70 +++++--------------
 pkgs/top-level/coq-packages.nix               |  1 +
 3 files changed, 77 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/development/coq-modules/coqhammer-tactics/default.nix

diff --git a/pkgs/development/coq-modules/coqhammer-tactics/default.nix b/pkgs/development/coq-modules/coqhammer-tactics/default.nix
new file mode 100644
index 000000000000..40d7743c0f4f
--- /dev/null
+++ b/pkgs/development/coq-modules/coqhammer-tactics/default.nix
@@ -0,0 +1,58 @@
+{ lib, mkCoqDerivation, coq, version ? null }:
+
+mkCoqDerivation {
+  inherit version;
+  pname = "coqhammer-tactics";
+  repo = "coqhammer";
+  opam-name = "coq-hammer-tactics";
+  owner = "lukaszcz";
+  defaultVersion = lib.switch coq.coq-version [
+    { case = "8.17"; out = "1.3.2-coq8.17"; }
+    { case = "8.16"; out = "1.3.2-coq8.16"; }
+    { case = "8.15"; out = "1.3.2-coq8.15"; }
+    { case = "8.14"; out = "1.3.2-coq8.14"; }
+    { case = "8.13"; out = "1.3.2-coq8.13"; }
+    { case = "8.12"; out = "1.3.2-coq8.12"; }
+    { case = "8.11"; out = "1.3.2-coq8.11"; }
+    { case = "8.10"; out = "1.3.2-coq8.10"; }
+  ] null;
+  release."1.3.2-coq8.17".sha256 = "sha256-2fw66z3yFKs5g+zNCeYXiEyxPzjUr+lGDciiQiuuMAs=";
+  release."1.3.2-coq8.16".sha256 = "sha256-+j2Mg9n4heXbhjRaqiTQfgBxRqfw6TPYbIuCdhu8OeE=";
+  release."1.3.2-coq8.15".sha256 = "sha256:0n0y9wda8bx88r17ls9541ibxw013ghp73zshgb65bi7ibznbhha";
+  release."1.3.2-coq8.15".rev = "9a3e689036f12c09800ca3bac05054af0cc49233";
+  release."1.3.2-coq8.14".sha256 = "sha256:1pvs4p95lr31jb86f33p2q9v8zq3xbci1fk6s6a2g2snfxng1574";
+  release."1.3.2-coq8.13".sha256 = "sha256:0krsm8qj9lgfbggxv2jhkbk3vy2cz63qypnarnl31fdmpykchi4b";
+  release."1.3.2-coq8.12".sha256 = "sha256:08mnr13lrdnpims6kf8pk6axf4s8qqs0a71hzg3frkx21d6nawhh";
+  release."1.3.2-coq8.11".sha256 = "sha256:1z54lmr180rdkv549f0dygxlmamsx3fygvsm0d7rz9j88f2z8kc5";
+  release."1.3.2-coq8.10".sha256 = "sha256:08d63ckiwjx07hy5smg5c7a6b3m3a8ra4ljk3z6597633dx85cd0";
+  release."1.3.1-coq8.13".sha256 = "033j6saw24anb1lqbgsg1zynxi2rnxq7pgqwh11k8r8y3xisz78w";
+  release."1.3.1-coq8.12".sha256 = "0xy3vy4rv8w5ydwb9nq8y4dcimd91yr0hak2j4kn02svssg1kv1y";
+  release."1.3.1-coq8.11".sha256 = "0i9nlcayq0ac95vc09d1w8sd221gdjs0g215n086qscqjwimnz8j";
+  release."1.3.1-coq8.10".sha256 = "0aq9qwqx680lkidhb77fmyq403rvfcdxch849x1pzy6a48rz5yra";
+  release."1.3-coq8.12".sha256   = "1q1y3cwhd98pkm98g71fsdjz85bfwgcz2xn7s7wwmiraifv5l6z8";
+  release."1.3-coq8.11".sha256   = "08zf8qfna7b9p2myfaz4g7bas3a1q1156x78n5isqivlnqfrjc1b";
+  release."1.3.1-coq8.13".version  = "1.3.1";
+  release."1.3.1-coq8.12".version  = "1.3.1";
+  release."1.3.1-coq8.11".version  = "1.3.1";
+  release."1.3.1-coq8.10".version  = "1.3.1";
+  release."1.3-coq8.12".version  = "1.3";
+  release."1.3-coq8.11".version  = "1.3";
+  release."1.3-coq8.10".version  = "1.3";
+  releaseRev = v: "refs/tags/v${v}";
+
+  useDune = true;
+  mlPlugin = true;
+
+  meta = with lib; {
+    homepage = "http://cl-informatik.uibk.ac.at/cek/coqhammer/";
+    description = "Reconstruction tactics for the hammer for Coq";
+    longDescription = ''
+      Collection of tactics that are used by the hammer for Coq
+      to reconstruct proofs found by automated theorem provers. When the hammer
+      has been successfully applied to a project, only this package needs
+      to be installed; the hammer plugin is not required.
+      '';
+    license = licenses.lgpl21;
+    maintainers = with maintainers; [ alizter vbgl ];
+  };
+}
diff --git a/pkgs/development/coq-modules/coqhammer/default.nix b/pkgs/development/coq-modules/coqhammer/default.nix
index edf573bcccf5..93bb5aa5df3c 100644
--- a/pkgs/development/coq-modules/coqhammer/default.nix
+++ b/pkgs/development/coq-modules/coqhammer/default.nix
@@ -1,66 +1,32 @@
-{ lib, mkCoqDerivation, coq, version ? null }:
+{ lib, mkCoqDerivation, coqhammer-tactics }:
 
 mkCoqDerivation {
-  inherit version;
   pname = "coqhammer";
+  opam-name = "coq-hammer";
   owner = "lukaszcz";
-  defaultVersion = with lib.versions; lib.switch coq.coq-version [
-    { case = "8.15"; out = "1.3.2-coq8.15"; }
-    { case = "8.14"; out = "1.3.2-coq8.14"; }
-    { case = "8.13"; out = "1.3.2-coq8.13"; }
-    { case = "8.12"; out = "1.3.2-coq8.12"; }
-    { case = "8.11"; out = "1.3.2-coq8.11"; }
-    { case = "8.10"; out = "1.3.2-coq8.10"; }
-    { case = "8.9";  out = "1.1.1-coq8.9"; }
-    { case = "8.8";  out = "1.1-coq8.8"; }
-  ] null;
-  release."1.3.2-coq8.15".sha256 = "sha256:0n0y9wda8bx88r17ls9541ibxw013ghp73zshgb65bi7ibznbhha";
-  release."1.3.2-coq8.15".rev = "9a3e689036f12c09800ca3bac05054af0cc49233";
-  release."1.3.2-coq8.14".sha256 = "sha256:1pvs4p95lr31jb86f33p2q9v8zq3xbci1fk6s6a2g2snfxng1574";
-  release."1.3.2-coq8.13".sha256 = "sha256:0krsm8qj9lgfbggxv2jhkbk3vy2cz63qypnarnl31fdmpykchi4b";
-  release."1.3.2-coq8.12".sha256 = "sha256:08mnr13lrdnpims6kf8pk6axf4s8qqs0a71hzg3frkx21d6nawhh";
-  release."1.3.2-coq8.11".sha256 = "sha256:1z54lmr180rdkv549f0dygxlmamsx3fygvsm0d7rz9j88f2z8kc5";
-  release."1.3.2-coq8.10".sha256 = "sha256:08d63ckiwjx07hy5smg5c7a6b3m3a8ra4ljk3z6597633dx85cd0";
-  release."1.3.1-coq8.13".sha256 = "033j6saw24anb1lqbgsg1zynxi2rnxq7pgqwh11k8r8y3xisz78w";
-  release."1.3.1-coq8.12".sha256 = "0xy3vy4rv8w5ydwb9nq8y4dcimd91yr0hak2j4kn02svssg1kv1y";
-  release."1.3.1-coq8.11".sha256 = "0i9nlcayq0ac95vc09d1w8sd221gdjs0g215n086qscqjwimnz8j";
-  release."1.3.1-coq8.10".sha256 = "0aq9qwqx680lkidhb77fmyq403rvfcdxch849x1pzy6a48rz5yra";
-  release."1.3-coq8.12".sha256   = "1q1y3cwhd98pkm98g71fsdjz85bfwgcz2xn7s7wwmiraifv5l6z8";
-  release."1.3-coq8.11".sha256   = "08zf8qfna7b9p2myfaz4g7bas3a1q1156x78n5isqivlnqfrjc1b";
-  release."1.3-coq8.10".sha256   = "1fj8497ir4m79hyrmmmmrag01001wrby0h24wv6525vz0w5py3cd";
-  release."1.1.1-coq8.9" = { sha256 = "1knjmz4hr8vlp103j8n4fyb2lfxysnm512gh3m2kp85n6as6fvb9";
-                             rev    = "f8b4d81a213aa1f25afbe53c7c9ca1b15e3d42bc"; };
-  release."1.1-coq8.8" =   { sha256 = "0ms086wp4jmrzyglb8wymchzyflflk01nsfsk4r6qv8rrx81nx9h";
-                             rev    = "c3cb54b4d5f33fab372d33c7189861368a08fa22"; };
 
-  release."1.3.1-coq8.13".version  = "1.3.1";
-  release."1.3.1-coq8.12".version  = "1.3.1";
-  release."1.3.1-coq8.11".version  = "1.3.1";
-  release."1.3.1-coq8.10".version  = "1.3.1";
-  release."1.3-coq8.12".version  = "1.3";
-  release."1.3-coq8.11".version  = "1.3";
-  release."1.3-coq8.10".version  = "1.3";
-  release."1.1.1-coq8.9".version = "1.1.1";
-  release."1.1-coq8.9".version   = "1.1";
-  releaseRev = v: "refs/tags/v${v}";
+  inherit (coqhammer-tactics) src version;
 
-  postPatch = ''
-    substituteInPlace Makefile.coq.local --replace \
-      '$(if $(COQBIN),$(COQBIN),`coqc -where | xargs dirname | xargs dirname`/bin/)' \
-      '$(out)/bin/'
-    substituteInPlace Makefile.coq.local --replace 'g++' 'c++' --replace 'gcc' 'cc'
-  '';
+  useDune = true;
+  mlPlugin = true;
 
-  preInstall = ''
-    mkdir -p $out/bin
-  '';
+  buildInputs = [
+    coqhammer-tactics
+  ];
 
-  mlPlugin = true;
+  propagatedBuildInputs = [
+    coqhammer-tactics
+  ];
 
   meta = with lib; {
     homepage = "http://cl-informatik.uibk.ac.at/cek/coqhammer/";
-    description = "Automation for Dependent Type Theory";
+    description = "General-purpose automated reasoning hammer tool for Coq";
+    longDescription = ''
+      A general-purpose automated reasoning hammer tool for Coq that combines
+      learning from previous proofs with the translation of problems to the
+      logics of automated systems and the reconstruction of successfully found proofs.
+      '';
     license = licenses.lgpl21;
-    maintainers = [ maintainers.vbgl ];
+    maintainers = with maintainers; [ alizter vbgl ];
   };
 }
diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index ca25f9beef52..ce5ae13f90b2 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -38,6 +38,7 @@ let
       coq-record-update = callPackage ../development/coq-modules/coq-record-update { };
       coqeal = callPackage ../development/coq-modules/coqeal {};
       coqhammer = callPackage ../development/coq-modules/coqhammer {};
+      coqhammer-tactics = callPackage ../development/coq-modules/coqhammer-tactics {};
       coqide = callPackage ../development/coq-modules/coqide {};
       coqprime = callPackage ../development/coq-modules/coqprime {};
       coqtail-math = callPackage ../development/coq-modules/coqtail-math {};
