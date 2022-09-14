From: "Lyle Mantooth" <lyle@menteeth.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use rebar3WithPlugins in mixRelease.
Date: Wed, 14 Sep 2022 14:08:30 +0000
Message-ID: <191194.patch.2ca9691d8be9@nixpkgs.nixlore.dev>
In-Reply-To: <191194@nixpkgs.nixlore.dev>
References: <191194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191194/commits/2ca9691d8be9fcefd3f99083d0e7ae4b59369dd4
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `buildPlugins` argument with default value of empty list for
backwards compatibility.
---
 pkgs/development/beam-modules/mix-release.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index 0b7229a21b5a..80d40cf0791d 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -1,10 +1,11 @@
-{ stdenv, lib, elixir, erlang, findutils, hex, rebar, rebar3, fetchMixDeps, makeWrapper, git, ripgrep }@inputs:
+{ stdenv, lib, elixir, erlang, findutils, hex, rebar, rebar3WithPlugins, fetchMixDeps, makeWrapper, git, ripgrep }@inputs:
 
 { pname
 , version
 , src
 , nativeBuildInputs ? [ ]
 , buildInputs ? [ ]
+, buildPlugins ? [ ]
 , meta ? { }
 , enableDebugInfo ? false
 , mixEnv ? "prod"
@@ -21,6 +22,9 @@
 , ...
 }@attrs:
 let
+  rebar3 = rebar3WithPlugins {
+    plugins = buildPlugins;
+  };
   # remove non standard attributes that cannot be coerced to strings
   overridable = builtins.removeAttrs attrs [ "compileFlags" "mixNixDeps" ];
 in
