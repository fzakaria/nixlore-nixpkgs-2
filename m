From: "Lyle Mantooth" <lyle@menteeth.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] rebar: cross compile support
Date: Tue, 21 Mar 2023 18:32:35 +0000
Message-ID: <222407.patch.2fb41673d5d2@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407/commits/2fb41673d5d2c3e369bfb61baf11047499eb4b9b
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/rebar/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/rebar/default.nix b/pkgs/development/tools/build-managers/rebar/default.nix
index 5d27f273d85b..febb2ff6ced9 100644
--- a/pkgs/development/tools/build-managers/rebar/default.nix
+++ b/pkgs/development/tools/build-managers/rebar/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   erlang,
+  pkgsBuildHost,
 }:
 
 stdenv.mkDerivation rec {
@@ -18,7 +19,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ erlang ];
 
-  buildPhase = "escript bootstrap";
+  buildPhase = "${pkgsBuildHost.beam_minimal.interpreters.erlang}/bin/escript bootstrap";
+
   installPhase = ''
     mkdir -p $out/bin
     cp rebar $out/bin/rebar
