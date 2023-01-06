From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tinyssh: add changelog to meta
Date: Fri, 06 Jan 2023 09:52:02 +0000
Message-ID: <209280.patch.c283557ebc84@nixpkgs.nixlore.dev>
In-Reply-To: <209280@nixpkgs.nixlore.dev>
References: <209280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209280/commits/c283557ebc845ae82cd2bd072f4ce44f1da4169f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update license
---
 pkgs/tools/networking/tinyssh/default.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/networking/tinyssh/default.nix b/pkgs/tools/networking/tinyssh/default.nix
index 6cf79945ebac..21d1f73851dc 100644
--- a/pkgs/tools/networking/tinyssh/default.nix
+++ b/pkgs/tools/networking/tinyssh/default.nix
@@ -1,4 +1,7 @@
-{ lib, stdenv, fetchFromGitHub }:
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
 
 stdenv.mkDerivation rec {
   pname = "tinyssh";
@@ -7,8 +10,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "janmojzis";
     repo = "tinyssh";
-    rev = version;
-    sha256 = "sha256-yEqPrLp14AF0L1QLoIcBhTphmd6qVzOB9EVW0Miy8yM=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-yEqPrLp14AF0L1QLoIcBhTphmd6qVzOB9EVW0Miy8yM=";
   };
 
   preConfigure = ''
@@ -19,10 +22,11 @@ stdenv.mkDerivation rec {
   DESTDIR = placeholder "out";
 
   meta = with lib; {
-    description = "minimalistic SSH server";
+    description = "Minimalistic SSH server";
     homepage = "https://tinyssh.org";
-    license = licenses.publicDomain;
+    changelog = "https://github.com/janmojzis/tinyssh/releases/tag/${version}";
+    license = licenses.cc0;
     platforms = platforms.unix;
-    maintainers = [ maintainers.kaction ];
+    maintainers = with maintainers: [ kaction ];
   };
 }
