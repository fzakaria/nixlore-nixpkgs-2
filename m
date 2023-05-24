From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zf: install shell files, run tests
Date: Wed, 24 May 2023 13:38:53 +0000
Message-ID: <233822.patch.dd3f0ee099fc@nixpkgs.nixlore.dev>
In-Reply-To: <233822@nixpkgs.nixlore.dev>
References: <233822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233822/commits/dd3f0ee099fc57be74dab478224af30d0521bfff
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also separate buildPhase to make nix-shell workable.
---
 pkgs/tools/misc/zf/default.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/zf/default.nix b/pkgs/tools/misc/zf/default.nix
index 98cdae6807fb..a34e85def589 100644
--- a/pkgs/tools/misc/zf/default.nix
+++ b/pkgs/tools/misc/zf/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   zig,
   testers,
+  installShellFiles,
   zf,
 }:
 stdenv.mkDerivation rec {
@@ -18,17 +19,33 @@ stdenv.mkDerivation rec {
     hash = "sha256-MzlSU5x2lb6PJZ/iNAi2aebfuClBprlfHMIG/4OPmuc=";
   };
 
-  nativeBuildInputs = [ zig ];
-
-  dontConfigure = true;
+  nativeBuildInputs = [ zig installShellFiles ];
 
   preBuild = ''
     export HOME=$TMPDIR
   '';
 
+  buildPhase = ''
+    runHook preBuild
+    zig build -Drelease-safe -Dcpu=baseline
+    runHook postBuild
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    zig build test
+    runHook postCheck
+  '';
+
   installPhase = ''
     runHook preInstall
     zig build -Drelease-safe -Dcpu=baseline --prefix $out install
+    installManPage doc/zf.1
+    installShellCompletion \
+      --bash complete/zf \
+      --fish complete/zf.fish \
+      --zsh complete/_zf
     runHook postInstall
   '';
 
