From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools.buildImage: Allow build on darwin
Date: Wed, 04 Aug 2021 09:24:30 +0000
Message-ID: <132640.patch.d77fd8f5855c@nixpkgs.nixlore.dev>
In-Reply-To: <132640@nixpkgs.nixlore.dev>
References: <132640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132640/commits/d77fd8f5855c752adb5f960b1de14905607da6fb
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed Docker can not run darwin exes, but darwin can build
Docker images, as some users already do with buildLayeredImage.
---
 pkgs/build-support/docker/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 4bda09670abf..1001f90023ae 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -549,8 +549,6 @@ rec {
             then tag
             else
               lib.head (lib.strings.splitString "-" (baseNameOf result.outPath));
-        # Docker can't be made to run darwin binaries
-        meta.badPlatforms = lib.platforms.darwin;
       } ''
         ${lib.optionalString (tag == null) ''
           outName="$(basename "$out")"
