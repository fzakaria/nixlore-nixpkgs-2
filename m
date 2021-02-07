From: "Ashlynn Anderson" <github@pea.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] releaseTools.debBuild: remove double lib in args
Date: Sun, 07 Feb 2021 16:03:23 +0000
Message-ID: <112310.patch.56dc6a7f0870@nixpkgs.nixlore.dev>
In-Reply-To: <112310@nixpkgs.nixlore.dev>
References: <112310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112310/commits/56dc6a7f0870ed543f4cc19a6193072588f47818
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to have been added during some sweeping changes, but breaks calling `releaseTools.debBuild`
---
 pkgs/build-support/release/debian-build.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/release/debian-build.nix b/pkgs/build-support/release/debian-build.nix
index 2544d5c740c2..4c2d82ce630b 100644
--- a/pkgs/build-support/release/debian-build.nix
+++ b/pkgs/build-support/release/debian-build.nix
@@ -2,7 +2,6 @@
 # that contains a Debian-like (i.e. dpkg-based) OS.
 
 { name ? "debian-build"
-, lib
 , diskImage
 , src, lib, stdenv, vmTools, checkinstall
 , fsTranslation ? false
