From: "Nick Hu" <me@nickhu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fonts.fontconfig-penultimate: remove dependency on fontconfig_210
Date: Mon, 17 Aug 2020 10:56:28 +0000
Message-ID: <95677.patch.3878497ec2f4@nixpkgs.nixlore.dev>
In-Reply-To: <95677@nixpkgs.nixlore.dev>
References: <95677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95677/commits/3878497ec2f460ff07ff56b6379e9a99bd5b2797
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/config/fonts/fontconfig-penultimate.nix  | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/nixos/modules/config/fonts/fontconfig-penultimate.nix b/nixos/modules/config/fonts/fontconfig-penultimate.nix
index 7e311a21acf6..17ff951096c9 100644
--- a/nixos/modules/config/fonts/fontconfig-penultimate.nix
+++ b/nixos/modules/config/fonts/fontconfig-penultimate.nix
@@ -7,24 +7,14 @@ let
 
   fcBool = x: "<bool>" + (boolToString x) + "</bool>";
 
-  # back-supported fontconfig version and package
-  # version is used for font cache generation
-  supportVersion = "210";
-  supportPkg     = pkgs."fontconfig_${supportVersion}";
-
   # latest fontconfig version and package
   # version is used for configuration folder name, /etc/fonts/VERSION/
-  # note: format differs from supportVersion and can not be used with makeCacheConf
   latestVersion  = pkgs.fontconfig.configVersion;
   latestPkg      = pkgs.fontconfig;
 
-  # supported version fonts.conf
-  supportFontsConf = pkgs.makeFontsConf { fontconfig = supportPkg; fontDirectories = config.fonts.fonts; };
-
   # configuration file to read fontconfig cache
   # version dependent
   # priority 0
-  cacheConfSupport = makeCacheConf { version = supportVersion; };
   cacheConfLatest  = makeCacheConf {};
 
   # generate the font cache setting file for a fontconfig version
@@ -186,7 +176,6 @@ let
     mkdir -p $latest_folder
 
     # fonts.conf
-    ln -s ${supportFontsConf} $support_folder/../fonts.conf
     ln -s ${latestPkg.out}/etc/fonts/fonts.conf \
           $latest_folder/../fonts.conf
 
@@ -196,7 +185,6 @@ let
     ln -s ${pkgs.fontconfig-penultimate}/etc/fonts/conf.d/*.conf \
           $latest_folder
 
-    ln -s ${cacheConfSupport} $support_folder/00-nixos-cache.conf
     ln -s ${cacheConfLatest}  $latest_folder/00-nixos-cache.conf
 
     rm $support_folder/10-antialias.conf $latest_folder/10-antialias.conf
