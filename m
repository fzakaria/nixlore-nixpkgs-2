From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cbqn: drop obsolete darwin flags
Date: Fri, 30 Dec 2022 17:50:37 +0000
Message-ID: <208389.patch.c7667f198fb5@nixpkgs.nixlore.dev>
In-Reply-To: <208389@nixpkgs.nixlore.dev>
References: <208389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208389/commits/c7667f198fb589dbd9d13860afce25e007edfb9a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was already done in f5c7a97d534a6cd0a5774e9f3a5fd045f998374d, but
reverted later by accident.
---
 pkgs/development/interpreters/bqn/cbqn/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
index 195ebe55893e..fbd78c81ebbf 100644
--- a/pkgs/development/interpreters/bqn/cbqn/default.nix
+++ b/pkgs/development/interpreters/bqn/cbqn/default.nix
@@ -45,7 +45,6 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
-  # TODO(@sternenseemann): allow building against dzaima's replxx fork
   buildInputs = [
     libffi
   ];
@@ -79,11 +78,6 @@ stdenv.mkDerivation rec {
   '')
   + lib.optionalString enableReplxx ''
     cp -r ${replxx-submodule} build/replxxLocal/
-  ''
-  # Need to adjust ld flags for darwin manually
-  # https://github.com/dzaima/CBQN/issues/26
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    makeFlagsArray+=(LD_LIBS="-ldl -lffi")
   '';
 
   outputs = [
