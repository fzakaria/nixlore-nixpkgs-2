From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyCA: 2.1 -> 4.5
Date: Fri, 12 May 2023 10:00:56 +0000
Message-ID: <230821.c1545494982@nixpkgs.nixlore.dev>
In-Reply-To: <230821@nixpkgs.nixlore.dev>
References: <230821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230821#issuecomment-1545494982
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/pkgs/applications/video/pyca/default.nix b/pkgs/applications/video/pyca/default.nix
index a2e5a4bcffe3..ab6461e434b4 100644
--- a/pkgs/applications/video/pyca/default.nix
+++ b/pkgs/applications/video/pyca/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildPythonApplication, python3, fetchFromGitHub, buildNpmPackage, jq }:
+{ stdenv, lib, python3, fetchFromGitHub, buildNpmPackage, jq }:
 
 let
   python = python3.override {
@@ -42,7 +42,7 @@ let
   };
 
 in
-buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "pyca";
   version = "4.5";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index daceb24ba260..c822d51f0121 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5640,9 +5640,7 @@ with pkgs;
 
   waitron = callPackage ../tools/networking/waitron { };
 
-  pyCA = callPackage ../applications/video/pyca {
-    inherit (python3Packages) buildPythonApplication;
-  };
+  pyCA = callPackage ../applications/video/pyca { };
 
   pyznap = python3Packages.callPackage ../tools/backup/pyznap { };
