From: "qubitnano" <shane.longshore@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Revert "Fix version number in build."
Date: Mon, 02 Oct 2023 03:54:45 +0000
Message-ID: <258516.patch.6b0de06df9b8@nixpkgs.nixlore.dev>
In-Reply-To: <258516@nixpkgs.nixlore.dev>
References: <258516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258516/commits/6b0de06df9b87c097e4abeb6d7e53da2707cc304
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit cf44f30b5f6b33b9ad5679de8b49710552a65d32.
---
 .../emulators/duckstation/default.nix           | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
index ecdc55ef9351..319edd9cbdf5 100644
--- a/pkgs/applications/emulators/duckstation/default.nix
+++ b/pkgs/applications/emulators/duckstation/default.nix
@@ -23,7 +23,7 @@
 , libbacktrace
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "duckstation";
   version = "unstable-2023-09-30";
 
@@ -34,15 +34,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-ktfZgacjkN6GQb1vLmyTZMr8QmmH12qAvFSIBTjgRSs=";
   };
 
-  # hack to fix missing version numbers in build (help->about and titlebar).
-  # src/scmversion/gen_scmversion.sh script expects to be in a git repo to generate these values.
-  # sh src/scmversion/gen_scmversion.sh in duckstation git repo manually on the rev commit and edit this.
-
-  git_hash = "${src.rev}";
-  git_branch = "master";
-  git_tag = "0.1-5889-gd5608bf1";
-  git_date = "2023-09-30T23:20:09+10:00";
-
   nativeBuildInputs = [
     cmake
     copyDesktopItems
@@ -80,12 +71,6 @@ stdenv.mkDerivation rec {
   postPatch = ''
       substituteInPlace src/CMakeLists.txt \
       --replace 'add_subdirectory(common-tests EXCLUDE_FROM_ALL)' 'add_subdirectory(common-tests)'
-
-      substituteInPlace src/scmversion/gen_scmversion.sh \
-      --replace "HASH=\$(git rev-parse HEAD)" "HASH=${git_hash}" \
-      --replace "BRANCH=\$(git rev-parse --abbrev-ref HEAD | tr -d '\r\n')" "BRANCH=${git_branch}" \
-      --replace "TAG=\$(git describe --tags --dirty --exclude latest --exclude preview --exclude legacy --exclude previous-latest | tr -d '\r\n')" "TAG=${git_tag}" \
-      --replace "DATE=\$(git log -1 --date=iso8601-strict --format=%cd)" "DATE=${git_date}"
   '';
 
   desktopItems = [
