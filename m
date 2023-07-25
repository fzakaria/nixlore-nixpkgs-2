From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitwarden-cli: add passthru.tests
Date: Tue, 25 Jul 2023 18:25:29 +0000
Message-ID: <245423.patch.3fbcc9f0c20b@nixpkgs.nixlore.dev>
In-Reply-To: <245423@nixpkgs.nixlore.dev>
References: <245423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245423/commits/3fbcc9f0c20be9af12282fe049e0ed7028f99cd6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bitwarden/cli.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/security/bitwarden/cli.nix b/pkgs/tools/security/bitwarden/cli.nix
index b2953bc4c358..446dc89bd8b7 100644
--- a/pkgs/tools/security/bitwarden/cli.nix
+++ b/pkgs/tools/security/bitwarden/cli.nix
@@ -5,6 +5,7 @@
 , fetchFromGitHub
 , python3
 , darwin
+, nixosTests
 }:
 
 let
@@ -36,6 +37,10 @@ in buildNpmPackage' rec {
 
   npmWorkspace = "apps/cli";
 
+  passthru.tests = {
+    vaultwarden = nixosTests.vaultwarden.sqlite;
+  };
+
   meta = with lib; {
     changelog = "https://github.com/bitwarden/clients/releases/tag/${src.rev}";
     description = "A secure and free password manager for all of your devices";
