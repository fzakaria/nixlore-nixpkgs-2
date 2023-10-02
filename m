From: "qubitnano" <shane.longshore@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Fix version number in build.
Date: Mon, 02 Oct 2023 03:54:44 +0000
Message-ID: <258516.patch.91d2d35e14b8@nixpkgs.nixlore.dev>
In-Reply-To: <258516@nixpkgs.nixlore.dev>
References: <258516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258516/commits/91d2d35e14b878540eaff0d45337a3e755418fcc
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cmake runs src/scmversion/gen_scmversion.sh which expects to be in a git repo, so scmversion.cpp is blank.
This leaves no build version in the title bar and help->about box.
This requires one to run the script in a cloned duckstation repo manually unless this can be automated
---
 .../emulators/duckstation/default.nix           | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
index 319edd9cbdf5..ecdc55ef9351 100644
--- a/pkgs/applications/emulators/duckstation/default.nix
+++ b/pkgs/applications/emulators/duckstation/default.nix
@@ -23,7 +23,7 @@
 , libbacktrace
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "duckstation";
   version = "unstable-2023-09-30";
 
@@ -34,6 +34,15 @@ stdenv.mkDerivation {
     hash = "sha256-ktfZgacjkN6GQb1vLmyTZMr8QmmH12qAvFSIBTjgRSs=";
   };
 
+  # hack to fix missing version numbers in build (help->about and titlebar).
+  # src/scmversion/gen_scmversion.sh script expects to be in a git repo to generate these values.
+  # sh src/scmversion/gen_scmversion.sh in duckstation git repo manually on the rev commit and edit this.
+
+  git_hash = "${src.rev}";
+  git_branch = "master";
+  git_tag = "0.1-5889-gd5608bf1";
+  git_date = "2023-09-30T23:20:09+10:00";
+
   nativeBuildInputs = [
     cmake
     copyDesktopItems
@@ -71,6 +80,12 @@ stdenv.mkDerivation {
   postPatch = ''
       substituteInPlace src/CMakeLists.txt \
       --replace 'add_subdirectory(common-tests EXCLUDE_FROM_ALL)' 'add_subdirectory(common-tests)'
+
+      substituteInPlace src/scmversion/gen_scmversion.sh \
+      --replace "HASH=\$(git rev-parse HEAD)" "HASH=${git_hash}" \
+      --replace "BRANCH=\$(git rev-parse --abbrev-ref HEAD | tr -d '\r\n')" "BRANCH=${git_branch}" \
+      --replace "TAG=\$(git describe --tags --dirty --exclude latest --exclude preview --exclude legacy --exclude previous-latest | tr -d '\r\n')" "TAG=${git_tag}" \
+      --replace "DATE=\$(git log -1 --date=iso8601-strict --format=%cd)" "DATE=${git_date}"
   '';
 
   desktopItems = [
