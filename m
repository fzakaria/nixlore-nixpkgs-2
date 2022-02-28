From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 5.4.3 + module
Date: Mon, 28 Feb 2022 10:50:05 +0000
Message-ID: <158586.c1054128258@nixpkgs.nixlore.dev>
In-Reply-To: <158586@nixpkgs.nixlore.dev>
References: <158586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158586#issuecomment-1054128258
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I just noticed is that the update script overwrites our changes.
```diff
diff --git a/pkgs/servers/web-apps/snipe-it/composer-env.nix b/pkgs/servers/web-apps/snipe-it/composer-env.nix
index 5d037816ab6..6c89bc81a34 100644
--- a/pkgs/servers/web-apps/snipe-it/composer-env.nix
+++ b/pkgs/servers/web-apps/snipe-it/composer-env.nix
@@ -7,7 +7,7 @@ let
   buildZipPackage = { name, src }:
     stdenv.mkDerivation {
       inherit name src;
-      nativeBuildInputs = [ unzip ];
+      buildInputs = [ unzip ];
       buildCommand = ''
         unzip $src
         baseDir=$(find . -type d -mindepth 1 -maxdepth 1)
diff --git a/pkgs/servers/web-apps/snipe-it/composition.nix b/pkgs/servers/web-apps/snipe-it/composition.nix
index e9026182e89..80ff46fa1f7 100644
--- a/pkgs/servers/web-apps/snipe-it/composition.nix
+++ b/pkgs/servers/web-apps/snipe-it/composition.nix
@@ -4,11 +4,7 @@
 
 let
   composerEnv = import ./composer-env.nix {
-    inherit (pkgs) stdenv lib writeTextFile fetchurl unzip;
-    # Requires PHP >= 7.4 and PHP < 8.0 as of v5.3.6
-    # https://snipe-it.readme.io/docs/requirements
-    php = pkgs.php74;
-    phpPackages = pkgs.php74Packages;
+    inherit (pkgs) stdenv lib writeTextFile fetchurl php unzip phpPackages;
   };
 in
 import ./php-packages.nix {
```
