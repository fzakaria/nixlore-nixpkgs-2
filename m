From: "Lucas Denefle" <lucas.denefle@converge.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools.buildNixShellImage: adds entrypoints for dockers
Date: Thu, 27 Apr 2023 18:09:31 +0000
Message-ID: <228574.patch.d7bbcb96f63c@nixpkgs.nixlore.dev>
In-Reply-To: <228574@nixpkgs.nixlore.dev>
References: <228574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228574/commits/d7bbcb96f63cb372dc79c42b1c785ab0d334f67c
X-GitHub-Login: ldenefle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current implementation does not allow to execute commands through
docker run directly, which is a problem in a lot of CI environment.

Now it's possible to do `docker run <docker-image> bash` and have access
to the shell environment.
---
 pkgs/build-support/docker/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 5f48fb9f7bdb..8f73e480e241 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -1107,6 +1107,15 @@ rec {
           ''}
         '';
 
+        entrypoint = writeScript "entry.sh" ''
+          #!${shell}
+          [ -e $stdenv/setup ] && source $stdenv/setup
+          PATH=${staticPath}:"$PATH"
+          SHELL=${lib.escapeShellArg shell}
+          BASH=${lib.escapeShellArg shell}
+          exec $@
+        '';
+
         # https://github.com/NixOS/nix/blob/2.8.0/src/libstore/globals.hh#L464-L465
         sandboxBuildDir = "/build";
 
@@ -1218,6 +1227,7 @@ rec {
           else [ shell rcfile ];
         config.WorkingDir = sandboxBuildDir;
         config.Env = lib.mapAttrsToList (name: value: "${name}=${value}") envVars;
+        config.Entrypoint = [entrypoint];
       };
 
   # Wrapper around streamNixShellImage to build an image from the result
