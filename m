From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discourse: use ghostscript-fonts for letter avatars
Date: Tue, 21 Sep 2021 17:25:30 +0000
Message-ID: <138823.patch.db7a3fc0bf21@nixpkgs.nixlore.dev>
In-Reply-To: <138823@nixpkgs.nixlore.dev>
References: <138823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138823/commits/db7a3fc0bf212ec089cedbfdad22c8ecbd8b5c99
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The letter avatar code expects imagmagick to be able to use
Helvetica. The ghostscript-fonts package includes a Helvetica
substitute that Discourse uses in its Docker container.

references:
- https://meta.discourse.org/t/new-letter-avatars-are-sometimes-blank/27225/6
- https://github.com/discourse/discourse_docker/commit/8ee0f7f4c8e0090f4c12ee53a70072aac875b838
---
 pkgs/servers/web-apps/discourse/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index c699c9fb1ed2..d7ec9ba69911 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -4,6 +4,7 @@
 , ruby, replace, gzip, gnutar, git, cacert, util-linux, gawk
 , imagemagick, optipng, pngquant, libjpeg, jpegoptim, gifsicle, libpsl
 , redis, postgresql, which, brotli, procps, rsync, nodePackages, v8
+, ghostscript
 
 , plugins ? []
 }@args:
@@ -297,6 +298,9 @@ let
       ln -sf ${assets} $out/share/discourse/public.dist/assets
       ${lib.concatMapStringsSep "\n" (p: "ln -sf ${p} $out/share/discourse/plugins/${p.pluginName or ""}") plugins}
 
+      substituteInPlace $out/share/discourse/lib/letter_avatar.rb --replace Helvetica \
+        ${ghostscript}/share/ghostscript/fonts/n019003l.pfb
+
       runHook postInstall
     '';
 
