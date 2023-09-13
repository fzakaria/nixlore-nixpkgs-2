From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mobilizon: remove obsolete pinned version for beamPackages, elixir
Date: Wed, 13 Sep 2023 18:37:10 +0000
Message-ID: <255004.patch.28a761869ca8@nixpkgs.nixlore.dev>
In-Reply-To: <255004@nixpkgs.nixlore.dev>
References: <255004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255004/commits/28a761869ca83e35a003b65bc7e23b63a75d51c3
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mobilizon/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/servers/mobilizon/default.nix b/pkgs/servers/mobilizon/default.nix
index eff6a0230e9b..f35718c6d1b5 100644
--- a/pkgs/servers/mobilizon/default.nix
+++ b/pkgs/servers/mobilizon/default.nix
@@ -1,8 +1,8 @@
 { lib
-, beam
 , callPackage
 , writeShellScriptBin
 , writeText
+, beamPackages
 , yarn2nix
 , mix2nix
 , fetchFromGitLab
@@ -16,9 +16,6 @@
 }:
 
 let
-  beamPackages = beam.packages.erlangR25.extend (self: super: {
-    elixir = super.elixir_1_14;
-  });
   inherit (beamPackages) mixRelease buildMix buildRebar3 fetchHex;
   common = callPackage ./common.nix { };
 in
