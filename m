From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] colima: do not override default buildGoModule phases
Date: Wed, 29 Jun 2022 06:23:10 +0000
Message-ID: <179522.patch.bd0178da5884@nixpkgs.nixlore.dev>
In-Reply-To: <179522@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522/commits/bd0178da588491bcf0a62df928b95e4903b243c0
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The colima Makefile does more or less the same as the `buildGoModule`
implementation. Instead of overriding it and using the Makefile
directly, we reproduce the behaviour desired behaviour by customising
env variables, e.g. `ldflags` and `subPackages`.

Co-authored-by: j-k <dev@j-k.io>
---
 .../virtualization/colima/default.nix         | 35 +++++++------------
 1 file changed, 13 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index b2c02e1549f7..036cd9e07239 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -2,12 +2,9 @@
 , buildGo118Module
 , fetchFromGitHub
 , installShellFiles
-, lima-unwrapped
+, lima
 , makeWrapper
-, git
-, perl
 , qemu
-, openssl
 }:
 
 buildGo118Module rec {
@@ -22,38 +19,32 @@ buildGo118Module rec {
     # We need the git revision
     leaveDotGit = true;
     postFetch = ''
-       git -C $out rev-parse --short HEAD > $out/.git-revision
-       rm -rf $out/.git
+      git -C $out rev-parse --short HEAD > $out/.git-revision
+      rm -rf $out/.git
     '';
   };
 
-  nativeBuildInputs = [ installShellFiles makeWrapper git openssl ];
+  nativeBuildInputs = [ installShellFiles makeWrapper ];
 
   vendorSha256 = "jDzDwK7qA9lKP8CfkKzfooPDrHuHI4OpiLXmX9vOpOg=";
 
   CGO_ENABLED = 0;
 
-  buildPhase = ''
-    runHook preBuild
-    make build VERSION=${version} REVISION=$(cat .git-revision)
-    runHook postBuild
-  '';
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/abiosoft/colima/config.appVersion=${version}"
+  ];
 
-  checkPhase = ''
-    runHook preCheck
-    make test
-    runHook postCheck
+  preBuild = ''
+    ldflags+=" -X github.com/abiosoft/colima/config.revision=$(cat .git-revision)"
   '';
 
-  installPhase = ''
-    runHook preInstall
-    make install INSTALL_DIR=$out/bin
-    runHook postInstall
-  '';
+  subPackages = [ "cmd/colima" ];
 
   postInstall = ''
     wrapProgram $out/bin/colima \
-      --prefix PATH : ${lib.makeBinPath [ lima-unwrapped qemu ]}
+      --prefix PATH : ${lib.makeBinPath [ lima qemu ]}
 
     installShellCompletion --cmd colima \
       --bash <($out/bin/colima completion bash) \
