From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rss-bridge: 2022-06-14 -> 2023-03-22
Date: Sat, 25 Mar 2023 12:58:56 +0000
Message-ID: <223066.patch.8affca3ac190@nixpkgs.nixlore.dev>
In-Reply-To: <223066@nixpkgs.nixlore.dev>
References: <223066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223066/commits/8affca3ac19017204cdfe28d93fa38aed64b51dd
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Meghea Iulian <iulian.meghea@gmail.com>
---
 pkgs/servers/web-apps/rss-bridge/default.nix | 13 +++-----
 pkgs/servers/web-apps/rss-bridge/paths.patch | 32 ++++++++++++++++++++
 2 files changed, 37 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/servers/web-apps/rss-bridge/paths.patch

diff --git a/pkgs/servers/web-apps/rss-bridge/default.nix b/pkgs/servers/web-apps/rss-bridge/default.nix
index 70cf53e725be..f8cc32048cd0 100644
--- a/pkgs/servers/web-apps/rss-bridge/default.nix
+++ b/pkgs/servers/web-apps/rss-bridge/default.nix
@@ -2,21 +2,18 @@
 
 stdenv.mkDerivation rec {
   pname = "rss-bridge";
-  version = "2022-06-14";
+  version = "2023-03-22";
 
   src = fetchFromGitHub {
     owner = "RSS-Bridge";
     repo = "rss-bridge";
     rev = version;
-    sha256 = "sha256-yH+m65CIZokZSbnv1zfpKC/Qr/mPPC6dG49Zn62X0l4=";
+    sha256 = "sha256-76XmPFb9w//GK9T4H41FxLBpWdTvJA28E0kWCCV/AFM=";
   };
 
-  postPatch = ''
-    substituteInPlace lib/rssbridge.php \
-      --replace "define('PATH_CACHE', PATH_ROOT . 'cache/');" "define('PATH_CACHE', getenv('RSSBRIDGE_DATA') . '/cache/');" \
-      --replace "define('FILE_CONFIG', PATH_ROOT . 'config.ini.php');" "define('FILE_CONFIG', getenv('RSSBRIDGE_DATA') . '/config.ini.php');" \
-      --replace "define('WHITELIST', PATH_ROOT . 'whitelist.txt');" "define('WHITELIST', getenv('RSSBRIDGE_DATA') . '/whitelist.txt');"
-  '';
+  patches = [
+    ./paths.patch
+  ];
 
   installPhase = ''
     mkdir $out/
diff --git a/pkgs/servers/web-apps/rss-bridge/paths.patch b/pkgs/servers/web-apps/rss-bridge/paths.patch
new file mode 100644
index 000000000000..0c81fdb3ba15
--- /dev/null
+++ b/pkgs/servers/web-apps/rss-bridge/paths.patch
@@ -0,0 +1,32 @@
+diff --git a/lib/RssBridge.php b/lib/RssBridge.php
+index 62e8acc5..00eca8be 100644
+--- a/lib/RssBridge.php
++++ b/lib/RssBridge.php
+@@ -25,8 +25,8 @@ final class RssBridge
+         Configuration::verifyInstallation();
+ 
+         $customConfig = [];
+-        if (file_exists(__DIR__ . '/../config.ini.php')) {
+-            $customConfig = parse_ini_file(__DIR__ . '/../config.ini.php', true, INI_SCANNER_TYPED);
++        if (file_exists(getenv('RSSBRIDGE_DATA') . '/config.ini.php')) {
++            $customConfig = parse_ini_file(getenv('RSSBRIDGE_DATA') . '/config.ini.php', true, INI_SCANNER_TYPED);
+         }
+         Configuration::loadConfiguration($customConfig, getenv());
+ 
+diff --git a/lib/bootstrap.php b/lib/bootstrap.php
+index 8e5cf69c..7fece356 100644
+--- a/lib/bootstrap.php
++++ b/lib/bootstrap.php
+@@ -28,10 +28,10 @@ const PATH_LIB_CACHES = __DIR__ . '/../caches/';
+ const PATH_LIB_ACTIONS = __DIR__ . '/../actions/';
+ 
+ /** Path to the cache folder */
+-const PATH_CACHE = __DIR__ . '/../cache/';
++define('PATH_CACHE', getenv('RSSBRIDGE_DATA') . '/cache/');
+ 
+ /** Path to the whitelist file */
+-const WHITELIST = __DIR__ . '/../whitelist.txt';
++define('WHITELIST', getenv('RSSBRIDGE_DATA') . '/whitelist.txt');
+ 
+ /** Path to the default whitelist file */
+ const WHITELIST_DEFAULT = __DIR__ . '/../whitelist.default.txt';
