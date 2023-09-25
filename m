From: "Sunghoon Kang" <me@hoon.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] flutter: revert unnecessary extension extraction
Date: Mon, 25 Sep 2023 00:44:01 +0000
Message-ID: <257166.patch.fc469a5da04f@nixpkgs.nixlore.dev>
In-Reply-To: <257166@nixpkgs.nixlore.dev>
References: <257166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257166/commits/fc469a5da04f4004d4b6f6a25fbff3e15e45d8d9
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sunghoon Kang <me@hoon.dev>
(cherry picked from commit 37a10c3cb7f0117ef0e0662e2059c5fd0ce6a4ce)
---
 .../development/compilers/flutter/engine-artifacts/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/flutter/engine-artifacts/default.nix b/pkgs/development/compilers/flutter/engine-artifacts/default.nix
index 32533d277bc2..249e9217325b 100644
--- a/pkgs/development/compilers/flutter/engine-artifacts/default.nix
+++ b/pkgs/development/compilers/flutter/engine-artifacts/default.nix
@@ -135,8 +135,7 @@ let
   mkArtifactDerivation = { platform ? null, variant ? null, subdirectory ? null, archive, ... }@args:
     let
       artifactDirectory = if platform == null then null else "${platform}${lib.optionalString (variant != null) "-${variant}"}";
-      archiveExtension = ".${(lib.last (lib.splitString "." archive))}";
-      archiveBasename = lib.removeSuffix archiveExtension archive;
+      archiveBasename = lib.removeSuffix ".${(lib.last (lib.splitString "." archive))}" archive;
       overrideUnpackCmd = builtins.elem archive [ "FlutterEmbedder.framework.zip" "FlutterMacOS.framework.zip" ];
     in
     stdenv.mkDerivation ({
