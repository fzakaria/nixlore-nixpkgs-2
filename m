From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets.plugins.{alternative,copyartifacts}: fix evaluation
Date: Mon, 18 Jan 2021 01:23:35 +0000
Message-ID: <109679.patch.02afbaf94e0e@nixpkgs.nixlore.dev>
In-Reply-To: <109679@nixpkgs.nixlore.dev>
References: <109679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109679/commits/02afbaf94e0ef820f52d4fa7088b885e935f7041
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 8c5d37129fc5097d9fb52e95fb07de75392d1c3c apparently did not
confirm that all its alterations resulted in evaluatable expressions,
meaning that these files became unevaluatable:

    error: undefined variable 'lib' at
    /var/nixup/nixpkgs/pkgs/tools/audio/beets/plugins/alternatives.nix:22:21

The fix is simply to make sure the required value is available as a
function argument.

Verified through evaluation.
---
 pkgs/tools/audio/beets/plugins/alternatives.nix  | 2 +-
 pkgs/tools/audio/beets/plugins/copyartifacts.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/audio/beets/plugins/alternatives.nix b/pkgs/tools/audio/beets/plugins/alternatives.nix
index a64cc5ebcada..24e16719af49 100644
--- a/pkgs/tools/audio/beets/plugins/alternatives.nix
+++ b/pkgs/tools/audio/beets/plugins/alternatives.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, beets, pythonPackages }:
+{ lib, stdenv, fetchFromGitHub, beets, pythonPackages }:
 
 pythonPackages.buildPythonApplication rec {
   pname = "beets-alternatives";
diff --git a/pkgs/tools/audio/beets/plugins/copyartifacts.nix b/pkgs/tools/audio/beets/plugins/copyartifacts.nix
index b339bc34ad20..313850e11228 100644
--- a/pkgs/tools/audio/beets/plugins/copyartifacts.nix
+++ b/pkgs/tools/audio/beets/plugins/copyartifacts.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, beets, pythonPackages, glibcLocales }:
+{ lib, stdenv, fetchFromGitHub, beets, pythonPackages, glibcLocales }:
 
 pythonPackages.buildPythonApplication {
   name = "beets-copyartifacts";
