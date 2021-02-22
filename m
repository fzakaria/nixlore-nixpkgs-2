From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] ammonite: factor out fetchArtifact.nix
Date: Mon, 22 Feb 2021 01:08:34 +0000
Message-ID: <113967.patch.b7fda7742e3a@nixpkgs.nixlore.dev>
In-Reply-To: <113967@nixpkgs.nixlore.dev>
References: <113967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113967/commits/b7fda7742e3a59d7fd96bc04c1e43dbc9bf9d506
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ammonite/default.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index 7858a3036a87..320469994859 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -1,18 +1,7 @@
-{ lib, stdenv, perl, buildPackages, zip, fetchFromGitHub, makeWrapper, writeText, fetchurl, ncurses, coreutils, bash, jdk, gnused, disableRemoteLogging ? true }:
+{ lib, stdenv, perl, callPackage, buildPackages, zip, fetchFromGitHub, makeWrapper, writeText, fetchurl, ncurses, coreutils, bash, jdk, gnused, disableRemoteLogging ? true }:
 
 let
-  # fetchurl enriched with artifact info in passthru parsed out of the url
-  artifact = {sha1, url}: fetchurl {
-               inherit sha1 url;
-               passthru = let
-                            m = builtins.match ''mirror://maven/(.+)/([a-zA-Z0-9._-]+)/([a-zA-Z0-9._-]+)/[a-zA-Z0-9._-]+\.jar'' url;
-                          in rec {
-                            groupId = lib.replaceStrings ["/"] ["."] (lib.elemAt m 0);
-                            artifactId = lib.elemAt m 1;
-                            version = lib.elemAt m 2;
-                            spec = "${groupId}:${artifactId}:${version}";
-                          };
-             };
+  artifact = callPackage ./fetchArtifact.nix {};
 
   common = { scala, deps }:
     stdenv.mkDerivation rec {
