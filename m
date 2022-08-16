From: "Alexo" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] dockerTools: remove macos restriction
Date: Tue, 16 Aug 2022 14:49:16 +0000
Message-ID: <186975.patch.7ce6293547ec@nixpkgs.nixlore.dev>
In-Reply-To: <186975@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975/commits/7ce6293547ec5b7fff7df7f15880edfb0784bf18
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 pkgs/build-support/docker/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index bcff8740c451..c3b6df3a9b0f 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -35,8 +35,6 @@
 , writePython3
 }:
 
-# Prevent infinite recursion error to happen with pkgs.pkgsCross.[ARCH]-darwin
-assert go.GOOS == "darwin" -> throw "can't build container image for `darwin` with `dockerTools`";
 
 let
   inherit (lib)
