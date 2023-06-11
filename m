From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] modules: fix fontconfig.nix to use '$dst', not 'dst'
Date: Sun, 11 Jun 2023 18:59:45 +0000
Message-ID: <237233.patch.4e2cfde94e3f@nixpkgs.nixlore.dev>
In-Reply-To: <237233@nixpkgs.nixlore.dev>
References: <237233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237233/commits/4e2cfde94e3f267c709876bbc05ba6f7455504a2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change non-default configs like:

    fonts.fontconfig.subpixel.rgba = "rgb"

fail to build the system as:

    fontconfig-conf> ln: failed to create symbolic link 'dst/': No such file or directory
---
 nixos/modules/config/fonts/fontconfig.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 95b1529e2a11..2eee5cd34d06 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -169,7 +169,7 @@ let
   replaceDefaultConfig = defaultConfig: newConfig: ''
     rm $dst/${defaultConfig}
     ln -s ${pkg.out}/share/fontconfig/conf.avail/${newConfig} \
-          dst/
+          $dst/
   '';
 
   # fontconfig configuration package
