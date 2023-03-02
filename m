From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildFHSUserEnv: rewrite not isNull check
Date: Thu, 02 Mar 2023 01:27:11 +0000
Message-ID: <219091.patch.81d23b8d3a02@nixpkgs.nixlore.dev>
In-Reply-To: <219091@nixpkgs.nixlore.dev>
References: <219091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219091/commits/81d23b8d3a022b5a74c9944a96e916c7f156382d
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Atemu <atemu.main@gmail.com>
---
 pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix | 2 +-
 pkgs/build-support/build-fhs-userenv/default.nix            | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
index d62e4d2a96f8..4604b92313f5 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
@@ -194,7 +194,7 @@ let
 
   bin = writeShellScriptBin name (bwrapCmd { initArgs = ''"$@"''; });
 
-  versionStr = lib.optionalString (! isNull version) ("-" + version);
+  versionStr = lib.optionalString (version != null) ("-" + version);
 
   nameAndVersion = name + versionStr;
 
diff --git a/pkgs/build-support/build-fhs-userenv/default.nix b/pkgs/build-support/build-fhs-userenv/default.nix
index ab890387e6d2..6f0adfb4e08c 100644
--- a/pkgs/build-support/build-fhs-userenv/default.nix
+++ b/pkgs/build-support/build-fhs-userenv/default.nix
@@ -23,7 +23,7 @@ let
     exec ${run} "$@"
   '';
 
-  versionStr = lib.optionalString (! isNull version) ("-" + version);
+  versionStr = lib.optionalString (version != null) ("-" + version);
 
   nameAndVersion = name + versionStr;
 
