From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.findlib: move destdir creation to installPhase
Date: Sun, 26 Dec 2021 20:48:15 +0000
Message-ID: <152276.patch.9a778368f2a6@nixpkgs.nixlore.dev>
In-Reply-To: <152276@nixpkgs.nixlore.dev>
References: <152276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152276/commits/9a778368f2a61787c2b9d100e364fc0474130175
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allows to use configurePhase in nix-shell
---
 pkgs/development/tools/ocaml/findlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/findlib/default.nix b/pkgs/development/tools/ocaml/findlib/default.nix
index d42441db6225..e7abf32eae5f 100644
--- a/pkgs/development/tools/ocaml/findlib/default.nix
+++ b/pkgs/development/tools/ocaml/findlib/default.nix
@@ -47,8 +47,8 @@ stdenv.mkDerivation rec {
 
     # run for every buildInput
     addEnvHooks "$targetOffset" addOCamlPath
-    # run before configurePhase, even without buildInputs, and not in nix-shell
-    preConfigureHooks+=(createOcamlDestDir)
+    # run before installPhase, even without buildInputs, and not in nix-shell
+    preInstallHooks+=(createOcamlDestDir)
     # run even in nix-shell, and even without buildInputs
     addEnvHooks "$hostOffset" exportOcamlDestDir
   '';
