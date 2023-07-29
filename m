From: "Charles Hall" <charles@computer.surgery>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] engage: install shell completions
Date: Sat, 29 Jul 2023 19:37:40 +0000
Message-ID: <246090.patch.cb4c6f051510@nixpkgs.nixlore.dev>
In-Reply-To: <246090@nixpkgs.nixlore.dev>
References: <246090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246090/commits/cb4c6f051510b42aae67d209eec0489698e0f7dd
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/engage/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/tools/misc/engage/default.nix b/pkgs/tools/misc/engage/default.nix
index c01dcc2e6879..f9b0f411ee8a 100644
--- a/pkgs/tools/misc/engage/default.nix
+++ b/pkgs/tools/misc/engage/default.nix
@@ -1,4 +1,5 @@
 { lib
+, installShellFiles
 , rustPlatform
 , fetchgit
 }:
@@ -19,6 +20,22 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-+4uqC0VoBSmkS9hYC1lzWeJmK873slZT04TljHPE+Eo=";
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = "installShellCompletion --cmd ${pname} "
+    + builtins.concatStringsSep
+      " "
+      (builtins.map
+        (shell: "--${shell} <($out/bin/${pname} self completions ${shell})")
+        [
+          "bash"
+          "fish"
+          "zsh"
+        ]
+      );
+
   meta = {
     description = "A task runner with DAG-based parallelism";
     homepage = "https://or.computer.surgery/charles/engage";
