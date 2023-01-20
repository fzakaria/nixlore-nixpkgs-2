From: "David Lewis" <davidalewis00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] (nextflow | development/interpreters/nextflow): (22.04.5 -> 22.10.0 |refactor)
Date: Fri, 20 Jan 2023 16:43:19 +0000
Message-ID: <211794.patch.053db77df2ef@nixpkgs.nixlore.dev>
In-Reply-To: <211794@nixpkgs.nixlore.dev>
References: <211794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211794/commits/053db77df2efd32618499966f2ddcfc87186f266
X-GitHub-Login: IllustratedMan-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/nextflow/default.nix         | 79 ++++++++++---------
 1 file changed, 40 insertions(+), 39 deletions(-)

diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
index 7f96a29039a6..3b5f0446a708 100644
--- a/pkgs/development/interpreters/nextflow/default.nix
+++ b/pkgs/development/interpreters/nextflow/default.nix
@@ -2,55 +2,56 @@
 , stdenv
 , fetchurl
 , makeWrapper
-, jre
+, openjdk17
 , wget
 , which
 , gnused
 , gawk
 , coreutils
+, buildFHSUserEnv
 }:
+let
+  nextflow = stdenv.mkDerivation rec {
+    pname = "nextflow";
+    version = "22.10.4";
 
-stdenv.mkDerivation rec {
-  pname = "nextflow";
-  version = "22.04.5";
+    src = fetchurl {
+      url = "https://github.com/nextflow-io/nextflow/releases/download/v${version}/nextflow-${version}-all";
+      sha256 = "sha256-/uwLB4oQU1EvLCHN/JL2JPkgYsSaPBSiAea3RYrlrHE=";
+    };
 
-  src = fetchurl {
-    url = "https://github.com/nextflow-io/nextflow/releases/download/v${version}/nextflow-${version}-all";
-    sha256 = "sha256-Lpxb0lGR/oiPzj6j+lySZwiRgkRgPgyjK7FX0BSejm4=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ jre wget which gnused gawk coreutils ];
-
-  dontUnpack = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    install -Dm755 $src $out/bin/nextflow
+    dontUnpack = true;
 
-    runHook postInstall
-  '';
+    nativeBuildInputs = [ makeWrapper ];
+    buildInputs = [ openjdk17 wget which gnused gawk coreutils ];
 
-  postFixup = ''
-    wrapProgram $out/bin/nextflow --prefix PATH : ${lib.makeBinPath buildInputs}
-  '';
-
-  meta = with lib; {
-    description = "A DSL for data-driven computational pipelines";
-    longDescription = ''
-      Nextflow is a bioinformatics workflow manager that enables the development of portable and reproducible workflows.
-
-      It supports deploying workflows on a variety of execution platforms including local, HPC schedulers, AWS Batch, Google Cloud Life Sciences, and Kubernetes.
-
-      Additionally, it provides support for manage your workflow dependencies through built-in support for Conda, Docker, Singularity, and Modules.
+    installPhase = ''
+      runHook preInstall
+      install -Dm755 $src $out/bin/nextflow
+      runHook postInstall
     '';
-    homepage = "https://www.nextflow.io/";
-    changelog = "https://github.com/nextflow-io/nextflow/releases";
-    license = licenses.asl20;
-    maintainers = [ maintainers.Etjean ];
-    mainProgram = "nextflow";
-    platforms = platforms.unix;
+    postFixup = ''
+      wrapProgram $out/bin/nextflow --prefix PATH : ${lib.makeBinPath buildInputs}
+    '';
+    meta = with lib; {
+      description = "A DSL for data-driven computational pipelines";
+      longDescription = ''
+        Nextflow is a bioinformatics workflow manager that enables the development of portable and reproducible workflows.
+        It supports deploying workflows on a variety of execution platforms including local, HPC schedulers, AWS Batch, Google Cloud Life Sciences, and Kubernetes.
+        Additionally, it provides support for manage your workflow dependencies through built-in support for Conda, Docker, Singularity, and Modules.
+      '';
+      homepage = "https://www.nextflow.io/";
+      changelog = "https://github.com/nextflow-io/nextflow/releases";
+      license = licenses.asl20;
+      maintainers = [ maintainers.Etjean maintainers.illustratedman-code maintainers.emiller88 maintainers.stianlagstad ];
+      mainProgram = "nextflow";
+      platforms = platforms.unix;
+    };
   };
+
+in
+buildFHSUserEnv {
+  name = "nextflow";
+  targetPkgs = pkgs: [ nextflow ];
+  runScript = "nextflow";
 }
