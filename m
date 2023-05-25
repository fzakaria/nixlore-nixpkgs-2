From: "Arijit Basu" <sayanarijit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jf: 0.2.2 -> 0.3.3
Date: Thu, 25 May 2023 14:46:44 +0000
Message-ID: <234005.patch.acb67f20f76a@nixpkgs.nixlore.dev>
In-Reply-To: <234005@nixpkgs.nixlore.dev>
References: <234005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234005/commits/acb67f20f76a47a3352f26200fd9a48ad4ba543d
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, install manpage.
---
 pkgs/development/tools/jf/default.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/jf/default.nix b/pkgs/development/tools/jf/default.nix
index 3d78f82fcaf0..fe8d18130e28 100644
--- a/pkgs/development/tools/jf/default.nix
+++ b/pkgs/development/tools/jf/default.nix
@@ -1,17 +1,26 @@
-{ lib, stdenv, rustPlatform, fetchFromGitHub }:
+{ lib, stdenv, rustPlatform, fetchFromGitHub, installShellFiles }:
 
 rustPlatform.buildRustPackage rec {
   pname = "jf";
-  version = "0.2.2";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "sayanarijit";
     repo = "jf";
     rev = "v${version}";
-    hash = "sha256-6x/WDsDHkQVjiere17XMY3lxG2M5bmTtdH1rMjii+NY=";
+    hash = "sha256-dZX8C/nJaKfgHsUAXR1DRZS+PWDZF+QDVpOSaOlwFp4=";
   };
 
-  cargoHash = "sha256-W8/6EiqevF7mX2cgdv9/USVnSVxQ/J6I3Cq/UJyZOxU=";
+  cargoHash = "sha256-H9UZCKy+0xL6J8f/6yCiM4X5TMOrN8UEEDwxqNR7xQY=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # skip auto manpage update
+  buildNoDefaultFeatures = true;
+
+  postInstall = ''
+    installManPage assets/jf.1
+  '';
 
   meta = with lib; {
     description = "A small utility to safely format and print JSON objects in the commandline";
