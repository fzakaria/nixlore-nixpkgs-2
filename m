From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hydra-unstable: refactor common.nix to support direct callPackage
Date: Thu, 27 Jan 2022 23:23:44 +0000
Message-ID: <157072.patch.e073f7da1458@nixpkgs.nixlore.dev>
In-Reply-To: <157072@nixpkgs.nixlore.dev>
References: <157072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157072/commits/e073f7da1458cd0b6bc3f5ac63f452c406953291
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/hydra/common.nix | 21 +++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/misc/hydra/common.nix b/pkgs/development/tools/misc/hydra/common.nix
index fd1896f24b81..13bf116f38af 100644
--- a/pkgs/development/tools/misc/hydra/common.nix
+++ b/pkgs/development/tools/misc/hydra/common.nix
@@ -3,9 +3,9 @@
 , top-git, mercurial, darcs, subversion, breezy, openssl, bzip2, libxslt
 , perl, postgresql, nukeReferences, git, boehmgc, nlohmann_json
 , docbook_xsl, openssh, gnused, coreutils, findutils, gzip, xz, gnutar
-, rpm, dpkg, cdrkit, pixz, lib, boost, autoreconfHook, src ? null, version ? null
-, migration ? false, patches ? []
-, tests ? {}, mdbook
+, rpm, dpkg, cdrkit, pixz, lib, boost, autoreconfHook, mdbook, nixosTests
+
+, migration ? false
 }:
 
 with stdenv;
@@ -80,8 +80,16 @@ let
   };
 in stdenv.mkDerivation rec {
   pname = "hydra";
+  version = "unstable-2021-08-11";
+
+  src = fetchFromGitHub {
+    owner = "NixOS";
+    repo = pname;
+    rev = "9bce425c3304173548d8e822029644bb51d35263";
+    sha256 = "sha256-tGzwKNW/odtAYcazWA9bPVSmVXMGKfXsqCA1UYaaxmU=";
+  };
 
-  inherit stdenv src version patches;
+  inherit stdenv;
 
   buildInputs =
     [ makeWrapper autoconf automake libtool unzip nukeReferences sqlite libpqxx_6
@@ -131,7 +139,10 @@ in stdenv.mkDerivation rec {
 
   dontStrip = true;
 
-  passthru = { inherit perlDeps migration tests; };
+  passthru = {
+    inherit perlDeps migration;
+    tests.basic = nixosTests.hydra.hydra-unstable;
+  };
 
   meta = with lib; {
     description = "Nix-based continuous build system";
