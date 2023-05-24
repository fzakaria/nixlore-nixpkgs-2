From: "rogarb" <rogarb@rgarbage.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] inotify-tools: add fanotifySupport option
Date: Wed, 24 May 2023 07:56:00 +0000
Message-ID: <233767.patch.961aff7c81ba@nixpkgs.nixlore.dev>
In-Reply-To: <233767@nixpkgs.nixlore.dev>
References: <233767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233767/commits/961aff7c81ba6437c07f767c8ed4a674d7c9ab2b
X-GitHub-Login: rogarb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option allows to build additional utils, fsnotifywait and
fsnotifywatch, which use the fanotify kernel API.

The fanotify support is enabled by default since it depends on
CONFIG_FANOTIFY which is enabled in the default config of the default
NixOS kernel.
---
 pkgs/development/tools/misc/inotify-tools/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/inotify-tools/default.nix b/pkgs/development/tools/misc/inotify-tools/default.nix
index d4e049f1d4e9..6ef730710390 100644
--- a/pkgs/development/tools/misc/inotify-tools/default.nix
+++ b/pkgs/development/tools/misc/inotify-tools/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, autoreconfHook, fetchFromGitHub, nix-update-script }:
+{ lib, stdenv, autoreconfHook, fetchFromGitHub, nix-update-script, fanotifySupport ? true }:
 
 stdenv.mkDerivation rec {
   pname = "inotify-tools";
@@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-EYWVSgwoMjAlc/V5kv+2jfxEqWVW/lEoIxVd+ctEMsk=";
   };
 
+  configureFlags = [
+    (lib.enableFeature fanotifySupport "fanotify")
+  ];
+
   nativeBuildInputs = [ autoreconfHook ];
 
   passthru = {
