From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildEnv: Prefer local builds
Date: Tue, 13 Jul 2021 08:19:11 +0000
Message-ID: <130076.patch.e9b7c987fefb@nixpkgs.nixlore.dev>
In-Reply-To: <130076@nixpkgs.nixlore.dev>
References: <130076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130076/commits/e9b7c987fefb8af18677ccea63a822a07799141c
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For things like the system path, there is almost no advantage in
building on a remote machine since it's only a bunch of links that are
created.
Even worse, the remote builder will have to substitute all packages just
for symlinking them into the env. Building this on the local machine
works around this because the local machine will have to have all
packages anyway.
---
 pkgs/build-support/buildenv/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index c2186cf6bfa0..68744ee21a4a 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -2,7 +2,7 @@
 # a fork of the buildEnv in the Nix distribution.  Most changes should
 # eventually be merged back into the Nix distribution.
 
-{ buildPackages, runCommand, lib, substituteAll }:
+{ buildPackages, runCommandLocal, lib, substituteAll }:
 
 lib.makeOverridable
 ({ name
@@ -51,7 +51,7 @@ let
   };
 in
 
-runCommand name
+runCommandLocal name
   rec {
     inherit manifest ignoreCollisions checkCollisionContents passthru
             meta pathsToLink extraPrefix postBuild
@@ -72,7 +72,6 @@ runCommand name
       priority = drv.meta.priority or 5;
     }) paths);
     preferLocalBuild = true;
-    allowSubstitutes = false;
     # XXX: The size is somewhat arbitrary
     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
   }
