From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] arcanist: apply nixpkgs-hammering recommendations
Date: Tue, 11 May 2021 15:33:34 +0000
Message-ID: <122596.patch.3e8b8ae5029e@nixpkgs.nixlore.dev>
In-Reply-To: <122596@nixpkgs.nixlore.dev>
References: <122596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122596/commits/3e8b8ae5029e0b4332f19ac4d1c75bed77d8c76b
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/arcanist/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/arcanist/default.nix b/pkgs/development/tools/misc/arcanist/default.nix
index e78bad908d1d..5a4fd094b5b6 100644
--- a/pkgs/development/tools/misc/arcanist/default.nix
+++ b/pkgs/development/tools/misc/arcanist/default.nix
@@ -30,7 +30,10 @@ stdenv.mkDerivation {
     rev = "2565cc7b4d1dbce6bc7a5b3c4e72ae94be4712fe";
     sha256 = "0jiv4aj4m5750dqw9r8hizjkwiyxk4cg4grkr63sllsa2dpiibxw";
   };
-  buildInputs = [ bison flex php installShellFiles ];
+
+  buildInputs = [ php ];
+
+  nativeBuildInputs = [ bison flex installShellFiles ];
 
   postPatch = lib.optionalString stdenv.isAarch64 ''
     substituteInPlace support/xhpast/Makefile \
@@ -38,11 +41,14 @@ stdenv.mkDerivation {
   '';
 
   buildPhase = ''
+    runHook preBuild
     make cleanall -C support/xhpast
     make xhpast -C support/xhpast
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin $out/libexec
     make install -C support/xhpast
     make cleanall -C support/xhpast
@@ -54,6 +60,7 @@ stdenv.mkDerivation {
     $out/bin/arc shell-complete --generate --
     installShellCompletion --cmd arc --bash $out/libexec/arcanist/support/shell/rules/bash-rules.sh
     installShellCompletion --cmd phage --bash $out/libexec/arcanist/support/shell/rules/bash-rules.sh
+    runHook postInstall
   '';
 
   doInstallCheck = true;
