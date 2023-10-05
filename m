From: "Luiz Ferraz" <luiz@lferraz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] turso-cli: Install shell completions
Date: Thu, 05 Oct 2023 01:01:56 +0000
Message-ID: <259090.patch.d8abaa6147ca@nixpkgs.nixlore.dev>
In-Reply-To: <259090@nixpkgs.nixlore.dev>
References: <259090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259090/commits/d8abaa6147ca60a5cb459df11f3126276009f874
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/turso-cli/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/tools/turso-cli/default.nix b/pkgs/development/tools/turso-cli/default.nix
index 36376e7c8579..f3b571a1281f 100644
--- a/pkgs/development/tools/turso-cli/default.nix
+++ b/pkgs/development/tools/turso-cli/default.nix
@@ -1,12 +1,16 @@
 {
   lib,
+  stdenv,
   buildGo121Module,
   fetchFromGitHub,
+  installShellFiles,
 }:
 buildGo121Module rec {
   pname = "turso-cli";
   version = "0.85.3";
 
+  nativeBuildInputs = [ installShellFiles ];
+
   src = fetchFromGitHub {
     owner = "tursodatabase";
     repo = "turso-cli";
@@ -23,6 +27,13 @@ buildGo121Module rec {
     echo "v${version}" > internal/cmd/version.txt
   '';
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd turso \
+      --bash <($out/bin/turso completion bash) \
+      --fish <($out/bin/turso completion fish) \
+      --zsh <($out/bin/turso completion zsh)
+  '';
+
   # Test_setDatabasesCache fails due to /homeless-shelter: read-only file system error.
   doCheck = false;
 
