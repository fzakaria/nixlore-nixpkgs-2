From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/discourse: Add rsync dependency
Date: Wed, 26 May 2021 14:48:26 +0000
Message-ID: <124505.patch.e9c5ee1c4e48@nixpkgs.nixlore.dev>
In-Reply-To: <124505@nixpkgs.nixlore.dev>
References: <124505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124505/commits/e9c5ee1c4e48dc996773ccdbc0347f18fad31db9
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is used for backup importing.
---
 pkgs/servers/web-apps/discourse/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 02ebb40d3843..12ae858ea3a4 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -1,7 +1,7 @@
 { stdenv, makeWrapper, runCommandNoCC, lib, nixosTests, writeShellScript
 , fetchFromGitHub, bundlerEnv, ruby, replace, gzip, gnutar, git, cacert
 , util-linux, gawk, imagemagick, optipng, pngquant, libjpeg, jpegoptim
-, gifsicle, libpsl, redis, postgresql, which, brotli, procps
+, gifsicle, libpsl, redis, postgresql, which, brotli, procps, rsync
 , nodePackages, v8
 }:
 
@@ -18,6 +18,7 @@ let
   runtimeDeps = [
     # For backups, themes and assets
     rubyEnv.wrappedRuby
+    rsync
     gzip
     gnutar
     git
