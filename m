From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rc: fix static build
Date: Fri, 24 Dec 2021 16:28:45 +0000
Message-ID: <152020.patch.2ac93b0fe8b4@nixpkgs.nixlore.dev>
In-Reply-To: <152020@nixpkgs.nixlore.dev>
References: <152020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152020/commits/2ac93b0fe8b4b4a22c6b5ba32ec2724a055a9163
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream source still uses old name of SIGCLD instead of SIGCHLD, and
musl libc does not provide shim. This is probably upstream bug.
---
 pkgs/shells/rc/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/rc/default.nix b/pkgs/shells/rc/default.nix
index 5783607751ad..3a23a7fcc8bd 100644
--- a/pkgs/shells/rc/default.nix
+++ b/pkgs/shells/rc/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, autoreconfHook, byacc
-, ncurses, readline
+, ncurses, readline, pkgsStatic
 , historySupport ? false, readlineSupport ? true }:
 
 stdenv.mkDerivation rec {
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
   buildInputs = [ ncurses ]
     ++ lib.optionals readlineSupport [ readline ];
 
+  CPPFLAGS = ["-DSIGCLD=SIGCHLD"];
+
   configureFlags = [
     "--enable-def-interp=${stdenv.shell}" #183
     ] ++ lib.optionals historySupport [ "--with-history" ]
@@ -31,7 +33,10 @@ stdenv.mkDerivation rec {
       --replace "$(git describe || echo '(git description unavailable)')" "${builtins.substring 0 7 src.rev}"
   '';
 
-  passthru.shellPath = "/bin/rc";
+  passthru = {
+    shellPath = "/bin/rc";
+    tests.static = pkgsStatic.rc;
+  };
 
   meta = with lib; {
     description = "The Plan 9 shell";
