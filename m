From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] migrate to wordpressPackages attribute
Date: Tue, 25 May 2021 13:48:36 +0000
Message-ID: <124383.patch.de6aa2aca1b3@nixpkgs.nixlore.dev>
In-Reply-To: <124383@nixpkgs.nixlore.dev>
References: <124383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124383/commits/de6aa2aca1b35849e39a9aa675c321c3f52acbe2
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/wordpress/plugins.nix | 10 +++++-----
 pkgs/top-level/all-packages.nix             |  7 ++++---
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/plugins.nix b/pkgs/servers/web-apps/wordpress/plugins.nix
index c952aa5ec51c..21c6af093c83 100644
--- a/pkgs/servers/web-apps/wordpress/plugins.nix
+++ b/pkgs/servers/web-apps/wordpress/plugins.nix
@@ -95,12 +95,12 @@ in rec {
     installPhase = "mkdir -p $out; cp -R * $out/";
   };
 
-  wp-user-avatar = mkWordpressPlugin {
-    pluginName = "wp-user-avatar";
+  wp-user-avatars = mkWordpressPlugin {
+    pluginName = "wp-user-avatars";
     version = "1.4.0";
     src = fetchurl {
       url = "https://downloads.wordpress.org/plugin/wp-user-avatars.zip";
-      sha256 = "1a1iliq8p20qnn5jq8qyz07cw03kiyggjvd8457dmlf5vhbljp0l";
+      sha256 = "1hllvg9xq4ahzj0mjwnzp5slh73f6w99ayg6885cr5imkwbal7v3";
     };
     buildInputs = [ pkgs.unzip ];
     installPhase = "mkdir -p $out; cp -R * $out/";
@@ -152,10 +152,10 @@ in rec {
 
   webp-converter-for-media = mkWordpressPlugin {
     pluginName = "webp-converter-for-media";
-    version = "3.0.1";
+    version = "3.0.3";
     src = fetchurl {
       url = "https://downloads.wordpress.org/plugin/webp-converter-for-media.zip";
-      sha256 = "1rf2h3gpyfdqh43qippplqrflkh50hdypssig1xnvjwga86abwc8";
+      sha256 = "0i55cq2xz3rv60l38iqmldjy4msmd22bnfgk2w6l0ahgfrxn58fq";
     };
     buildInputs = [ pkgs.unzip ];
     installPhase = "mkdir -p $out; cp -R * $out/";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ce11e6d58d0..0e44c16fcc70 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31165,9 +31165,10 @@ in
 
   wordpress = callPackage ../servers/web-apps/wordpress { };
 
-  wordpressPlugins = recurseIntoAttrs (callPackage ../servers/web-apps/wordpress/plugins.nix { });
-
-  wordpressThemes = recurseIntoAttrs (callPackage ../servers/web-apps/wordpress/themes.nix { });
+  wordpressPackages = {
+    plugins = recurseIntoAttrs (callPackage ../servers/web-apps/wordpress/plugins.nix { });
+    themes = recurseIntoAttrs (callPackage ../servers/web-apps/wordpress/themes.nix { });
+  };
 
   wprecon = callPackage ../tools/security/wprecon { };
 
