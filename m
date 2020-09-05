From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparkleshare: Add git-lfs dependency.
Date: Sat, 05 Sep 2020 15:43:32 +0000
Message-ID: <97239.patch.c6268906e7e1@nixpkgs.nixlore.dev>
In-Reply-To: <97239@nixpkgs.nixlore.dev>
References: <97239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97239/commits/c6268906e7e1cdd5c98526db41255c9f6e7af5d2
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SparkleShare failed to sync some repos because it failed to find the git-lfs command.
---
 pkgs/applications/version-management/sparkleshare/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/sparkleshare/default.nix b/pkgs/applications/version-management/sparkleshare/default.nix
index d4ae8a95b3ee..ef61d518a1ec 100644
--- a/pkgs/applications/version-management/sparkleshare/default.nix
+++ b/pkgs/applications/version-management/sparkleshare/default.nix
@@ -3,6 +3,7 @@
   coreutils,
   fetchFromGitHub,
   git,
+  git-lfs,
   glib,
   gtk-sharp-3_0,
   lib,
@@ -58,6 +59,7 @@ stdenv.mkDerivation rec {
           paths = [
             coreutils
             git
+            git-lfs
             glib
             mono
             openssh
