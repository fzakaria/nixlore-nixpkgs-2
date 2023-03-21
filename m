From: "Lyle Mantooth" <lyle@menteeth.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] rebar3: use erlang from pkgsBuildHost to build
Date: Tue, 21 Mar 2023 18:32:36 +0000
Message-ID: <222407.patch.c121b3ce0024@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407/commits/c121b3ce0024da3894aefa0abc237dda030efeb4
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/rebar3/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
index e9b6b2870376..188d4b9467e2 100644
--- a/pkgs/development/tools/build-managers/rebar3/default.nix
+++ b/pkgs/development/tools/build-managers/rebar3/default.nix
@@ -12,6 +12,7 @@
   git,
   gnused,
   nix,
+  pkgsBuildHost,
   rebar3-nix,
 }:
 
@@ -19,6 +20,7 @@ let
   version = "3.26.0";
   owner = "erlang";
   deps = import ./rebar-deps.nix { inherit fetchFromGitHub fetchgit fetchHex; };
+  escript = "${pkgsBuildHost.beam_minimal.interpreters.erlang}/bin/escript";
   rebar3 = stdenv.mkDerivation rec {
     pname = "rebar3";
     inherit version erlang;
@@ -51,7 +53,7 @@ let
     '';
 
     buildPhase = ''
-      HOME=. escript bootstrap
+      HOME=. ${escript} bootstrap
     '';
 
     checkPhase = ''
