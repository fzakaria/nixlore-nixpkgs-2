From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installation-cd-base: include edition to distinguish different self build iso's by default
Date: Sun, 21 May 2023 13:42:21 +0000
Message-ID: <233236.patch.729908a5878d@nixpkgs.nixlore.dev>
In-Reply-To: <233236@nixpkgs.nixlore.dev>
References: <233236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233236/commits/729908a5878d0af8b0e2bcadee5ae5fa77617c2f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/image/file-options.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/image/file-options.nix b/nixos/modules/image/file-options.nix
index 4a6b377111a0..f7ee5705db04 100644
--- a/nixos/modules/image/file-options.nix
+++ b/nixos/modules/image/file-options.nix
@@ -8,8 +8,8 @@
   options.image = {
     baseName = lib.mkOption {
       type = lib.types.str;
-      default = "nixos-image-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}";
-      defaultText = lib.literalExpression "nixos-image-\${config.system.nixos.label}-\${pkgs.stdenv.hostPlatform.system}";
+      default = "nixos-image-${config.isoImage.edition}-${config.system.nixos.label}-${pkgs.stdenv.hostPlatform.system}";
+      defaultText = lib.literalExpression "nixos-image-\${config.isoImage.edition}-\${config.system.nixos.label}-\${pkgs.stdenv.hostPlatform.system}";
       description = ''
         Basename of the image filename without any extension (e.g. `image_1`).
       '';
