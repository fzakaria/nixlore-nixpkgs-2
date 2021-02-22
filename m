From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] ammonite: factor out fetchArtifact.nix
Date: Mon, 22 Feb 2021 01:08:33 +0000
Message-ID: <113967.patch.f2e9c27110f6@nixpkgs.nixlore.dev>
In-Reply-To: <113967@nixpkgs.nixlore.dev>
References: <113967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113967/commits/f2e9c27110f615680e448fc8212ee72a62458ffb
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ammonite/3.nix | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/tools/ammonite/3.nix b/pkgs/development/tools/ammonite/3.nix
index db9c2abc5fd5..316266e756c0 100644
--- a/pkgs/development/tools/ammonite/3.nix
+++ b/pkgs/development/tools/ammonite/3.nix
@@ -1,20 +1,7 @@
-{ lib, stdenv, buildPackages, zip, perl, fetchFromGitHub, makeWrapper, writeText, fetchurl, ncurses, coreutils, bash, jdk, gnused, disableRemoteLogging ? true }:
+{ lib, stdenv, callPackage, buildPackages, zip, perl, fetchFromGitHub, makeWrapper, writeText, fetchurl, ncurses, coreutils, bash, jdk, gnused, disableRemoteLogging ? true }:
 
 let
-  # fetchurl enriched with artifact info in passthru parsed out of the url
-  artifact = {sha1, url}: fetchurl {
-               inherit sha1 url;
-               passthru = let
-                            m = builtins.match ''(mirror://maven|https://scala-ci.typesafe.com/artifactory/scala-integration)/(.+)/([a-zA-Z0-9._-]+)/([a-zA-Z0-9._-]+)/[a-zA-Z0-9._-]+\.jar'' url;
-                          in
-                            if m == null then throw "error parsing artifact url ${url}" else
-                            rec {
-                              groupId = lib.replaceStrings ["/"] ["."] (lib.elemAt m 1);
-                              artifactId = lib.elemAt m 2;
-                              version = lib.elemAt m 3;
-                              spec = "${groupId}:${artifactId}:${version}";
-                            };
-             };
+  artifact = callPackage ./fetchArtifact.nix {};
 
   # Beware that this requires both versions to have the same tasty format version.
   # For example, 2.13.4 and 3.0.0-M1 do, while 2.13.4 and 3.0.0-M{2,3} don't.
