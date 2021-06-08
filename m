From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] compcert: remove version 3.7
Date: Tue, 08 Jun 2021 14:10:51 +0000
Message-ID: <126214.patch.622877dd74b7@nixpkgs.nixlore.dev>
In-Reply-To: <126214@nixpkgs.nixlore.dev>
References: <126214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126214/commits/622877dd74b755b786d7fff8a2af112d79b9c7a6
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a consequence, also remove VST version 2.6

These were broken.
---
 pkgs/development/coq-modules/VST/default.nix  |  2 -
 .../coq-modules/compcert/default.nix          | 41 ++++++-------------
 2 files changed, 13 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/coq-modules/VST/default.nix b/pkgs/development/coq-modules/VST/default.nix
index ad5caec94921..c3bd33ce4bfd 100644
--- a/pkgs/development/coq-modules/VST/default.nix
+++ b/pkgs/development/coq-modules/VST/default.nix
@@ -9,10 +9,8 @@ with lib; mkCoqDerivation {
   inherit version;
   defaultVersion = with versions; switch coq.coq-version [
     { case = range "8.12" "8.13"; out = "2.7.1"; }
-    { case = "8.11"; out = "2.6"; }
   ] null;
   release."2.7.1".sha256 = "1674j7bkvihiv19vizm99dp6gj3lryb00zx6a87jz214f3ydcvnj";
-  release."2.6".sha256 = "00bf9hl4pvmsqa08lzjs1mrxyfgfxq4k6778pnldmc8ichm90jgk";
   releaseRev = v: "v${v}";
   propagatedBuildInputs = [ compcert ];
 
diff --git a/pkgs/development/coq-modules/compcert/default.nix b/pkgs/development/coq-modules/compcert/default.nix
index 45d3702831f3..978cea5b09e4 100644
--- a/pkgs/development/coq-modules/compcert/default.nix
+++ b/pkgs/development/coq-modules/compcert/default.nix
@@ -15,18 +15,18 @@ let compcert = mkCoqDerivation rec {
   releaseRev = v: "v${v}";
 
   defaultVersion =  with versions; switch coq.version [
-      { case = range "8.8" "8.11";  out = "3.7"; }
-      { case = range "8.12" "8.13"; out = "3.8"; }
+      { case = range "8.8" "8.13"; out = "3.8"; }
     ] null;
 
   release = {
-    "3.7".sha256 = "1h4zhk9rrqki193nxs9vjvya7nl9yxjcf07hfqb6g77riy1vd2jr";
     "3.8".sha256 = "1gzlyxvw64ca12qql3wnq3bidcx9ygsklv9grjma3ib4hvg7vnr7";
     "3.9".sha256 = "1srcz2dqrvmbvv5cl66r34zqkm0hsbryk7gd3i9xx4slahc9zvdb";
   };
 
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = with ocamlPackages; [ ocaml findlib menhir menhirLib ] ++ [ coq coq2html ];
+  propagatedBuildInputs = [ flocq ];
+
   enableParallelBuilding = true;
 
   postPatch = ''
@@ -35,6 +35,15 @@ let compcert = mkCoqDerivation rec {
       --replace '{toolprefix}gcc' '{toolprefix}cc'
   '';
 
+  configurePhase = ''
+    ./configure -clightgen \
+    -prefix $out \
+    -coqdevdir $lib/lib/coq/${coq.coq-version}/user-contrib/compcert/ \
+    -toolprefix ${tools}/bin/ \
+    -use-external-Flocq \
+    ${if stdenv.isDarwin then "x86_64-macosx" else "x86_64-linux"}
+  '';
+
   installTargets = "documentation install";
   postInstall = ''
     # move man into place
@@ -64,22 +73,9 @@ let compcert = mkCoqDerivation rec {
   };
 }; in
 compcert.overrideAttrs (o:
-  let useExternalFlocq = with lib.versions; range "3.8" "3.9" o.version; in
   {
     patches = with versions; switch [ coq.version o.version ] [
-      { cases = [ (isEq "8.11") "3.7" ];
-        out = [
-          (fetchpatch {
-            url = "https://github.com/AbsInt/CompCert/commit/0a2db0269809539ccc66f8ec73637c37fbd23580.patch";
-            sha256 = "0n8qrba70x8f422jdvq9ddgsx6avf2dkg892g4ldh3jiiidyhspy";
-          })
-          (fetchpatch {
-            url = "https://github.com/AbsInt/CompCert/commit/5e29f8b5ba9582ecf2a1d0baeaef195873640607.patch";
-            sha256 = "184nfdgxrkci880lkaj5pgnify3plka7xfgqrgv16275sqppc5hc";
-          })
-        ];
-      }
-      { cases = [ (range "8.12" "8.13") "3.8" ];
+      { cases = [ (range "8.12.2" "8.13.2") "3.8" ];
         out = [
           # Support for Coq 8.12.2
           (fetchpatch {
@@ -109,16 +105,5 @@ compcert.overrideAttrs (o:
         ];
       }
     ] [];
-
-    propagatedBuildInputs = optional useExternalFlocq [ flocq ];
-
-    configurePhase = ''
-      ./configure -clightgen \
-      -prefix $out \
-      -coqdevdir $lib/lib/coq/${coq.coq-version}/user-contrib/compcert/ \
-      -toolprefix ${tools}/bin/ \
-      ${optionalString useExternalFlocq "-use-external-Flocq"} \
-      ${if stdenv.isDarwin then "x86_64-macosx" else "x86_64-linux"}
-    '';
   }
 )
