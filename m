From: "David Houston" <houstdav000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nixos/virtualisation/linode-image: Shorten Script
Date: Mon, 17 Jan 2022 22:33:41 +0000
Message-ID: <155426.patch.c67d6008caa8@nixpkgs.nixlore.dev>
In-Reply-To: <155426@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426/commits/c67d6008caa811e7e79bd65fc57178a5339a523f
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace PATH modification with direct package path substitution as
recommended by @lilyinstarlight.
---
 nixos/modules/virtualisation/linode-image.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/linode-image.nix b/nixos/modules/virtualisation/linode-image.nix
index 8e70cff7f902..1b6df8e953f1 100644
--- a/nixos/modules/virtualisation/linode-image.nix
+++ b/nixos/modules/virtualisation/linode-image.nix
@@ -48,8 +48,7 @@ in
     system.build.linodeImage = import ../../lib/make-disk-image.nix {
       name = "linode-image";
       postVM = ''
-        PATH=$PATH:${with pkgs; lib.makeBinPath [ gzip ]}
-        gzip -${toString cfg.compressionLevel} -c -- $diskImage > \
+        ${pkgs.gzip}/bin/gzip -${toString cfg.compressionLevel} -c -- $diskImage > \
         $out/nixos-image-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}.img.gz
         rm $diskImage
       '';
