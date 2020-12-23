From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] use lib only where required
Date: Wed, 23 Dec 2020 04:31:02 +0000
Message-ID: <107440.patch.f38079ff9581@nixpkgs.nixlore.dev>
In-Reply-To: <107440@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440/commits/f38079ff95813ff20ca8b8077e187baa54e90240
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use standard phases
---
 pkgs/development/beam-modules/fetch-mix-deps.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
index 5103e63dce59..020a82ad70b7 100644
--- a/pkgs/development/beam-modules/fetch-mix-deps.nix
+++ b/pkgs/development/beam-modules/fetch-mix-deps.nix
@@ -1,14 +1,10 @@
-{ stdenvNoCC, elixir, hex, rebar, rebar3, cacert, git }:
+{ stdenvNoCC, lib, elixir, hex, rebar, rebar3, cacert, git }:
 
 { name, version, sha256, src, mixEnv ? "prod", debug ? false, meta ? { } }:
 
-with stdenvNoCC.lib;
-
 stdenvNoCC.mkDerivation ({
   name = "mix-deps-${name}-${version}";
 
-  phases = [ "configurePhase" "downloadPhase" ];
-
   nativeBuildInputs = [ elixir hex cacert git ];
 
   inherit src;
@@ -29,9 +25,9 @@ stdenvNoCC.mkDerivation ({
     export REBAR_CACHE_DIR="$TMPDIR/rebar3.cache"
   '';
 
-  downloadPhase = ''
-    ln -s ${src}/mix.exs ./mix.exs
-    ln -s ${src}/mix.lock ./mix.lock
+  dontBuild = true;
+
+  installPhase = ''
     mix deps.get --only ${mixEnv}
   '';
 
@@ -39,6 +35,6 @@ stdenvNoCC.mkDerivation ({
   outputHashMode = "recursive";
   outputHash = sha256;
 
-  impureEnvVars = stdenvNoCC.lib.fetchers.proxyImpureEnvVars;
+  impureEnvVars = lib.fetchers.proxyImpureEnvVars;
   inherit meta;
 })
