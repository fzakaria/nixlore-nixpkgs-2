From: "rogarb" <rogarb@rgarbage.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] inotify-tools: refactor using `finalAttrs` syntax
Date: Wed, 24 May 2023 07:56:01 +0000
Message-ID: <233767.patch.5b9b7aad98a4@nixpkgs.nixlore.dev>
In-Reply-To: <233767@nixpkgs.nixlore.dev>
References: <233767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233767/commits/5b9b7aad98a46079af423c8c61e6601f135e119c
X-GitHub-Login: rogarb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `finalAttrs` syntax allows to get rid of using recursive attribute
sets for package definition.

https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
---
 pkgs/development/tools/misc/inotify-tools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/inotify-tools/default.nix b/pkgs/development/tools/misc/inotify-tools/default.nix
index 6ef730710390..e6115180e059 100644
--- a/pkgs/development/tools/misc/inotify-tools/default.nix
+++ b/pkgs/development/tools/misc/inotify-tools/default.nix
@@ -1,13 +1,13 @@
 { lib, stdenv, autoreconfHook, fetchFromGitHub, nix-update-script, fanotifySupport ? true }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "inotify-tools";
   version = "3.22.6.0";
 
   src = fetchFromGitHub {
     repo = "inotify-tools";
     owner = "inotify-tools";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "sha256-EYWVSgwoMjAlc/V5kv+2jfxEqWVW/lEoIxVd+ctEMsk=";
   };
 
@@ -27,4 +27,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ marcweber pSub shamilton ];
     platforms = platforms.linux;
   };
-}
+})
