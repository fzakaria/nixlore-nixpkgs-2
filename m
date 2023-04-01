From: "Alexis Praga" <alexis.praga@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextflow: correcting #224242
Date: Sat, 01 Apr 2023 21:55:45 +0000
Message-ID: <224279.patch.5f34a3008dc8@nixpkgs.nixlore.dev>
In-Reply-To: <224279@nixpkgs.nixlore.dev>
References: <224279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224279/commits/5f34a3008dc820c0fd0543c59a3638007d2a5c48
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update introduces a sandbox environment. Nextflow requires an internet connection to download dependencies. Thus, it can fails in some closed environment
---
 pkgs/development/interpreters/nextflow/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
index 1d3d1070fc71..a1231bd1749d 100644
--- a/pkgs/development/interpreters/nextflow/default.nix
+++ b/pkgs/development/interpreters/nextflow/default.nix
@@ -11,14 +11,13 @@
 , buildFHSUserEnv
 }:
 
-let
-  nextflow =
 stdenv.mkDerivation rec {
   pname = "nextflow";
   version = "22.10.6";
 
   src = fetchurl {
     url = "https://github.com/nextflow-io/nextflow/releases/download/v${version}/nextflow-${version}-all";
+    # hash = "sha256-xxzeYsKxWRnzr0W6CD+yjoAXwCN/AbN5P4HhH1oftnrjY=";
     hash = "sha256-zeYsKxWRnzr0W6CD+yjoAXwCN/AbN5P4HhH1oftnrjY=";
   };
 
@@ -65,13 +64,4 @@ stdenv.mkDerivation rec {
     mainProgram = "nextflow";
     platforms = platforms.unix;
   };
-};
-in
-if stdenv.isLinux then
-  buildFHSUserEnv
-  {
-    name = "nextflow";
-    targetPkgs = pkgs: [ nextflow ];
-    runScript = "nextflow";
-  }
-else nextflow
+}
