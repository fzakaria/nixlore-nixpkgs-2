From: "Tobias Stenzel" <ts@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] matomo-beta: 4.14.3-b6 -> 5.0.0-rc3
Date: Thu, 05 Oct 2023 08:14:44 +0000
Message-ID: <259143.patch.d5fc54291fd5@nixpkgs.nixlore.dev>
In-Reply-To: <259143@nixpkgs.nixlore.dev>
References: <259143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259143/commits/d5fc54291fd5040e567c251f8e11ebecebc15be0
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* https://matomo.org/changelog/matomo-5-0-0-rc/
---
 .../web-apps/matomo/change-path-geoip2-4.x.patch      | 10 ++++++++++
 .../web-apps/matomo/change-path-geoip2-5.x.patch      | 10 ++++++++++
 pkgs/servers/web-apps/matomo/change-path-geoip2.patch | 11 -----------
 pkgs/servers/web-apps/matomo/default.nix              | 11 ++++++-----
 4 files changed, 26 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/servers/web-apps/matomo/change-path-geoip2-4.x.patch
 create mode 100644 pkgs/servers/web-apps/matomo/change-path-geoip2-5.x.patch
 delete mode 100644 pkgs/servers/web-apps/matomo/change-path-geoip2.patch

diff --git a/pkgs/servers/web-apps/matomo/change-path-geoip2-4.x.patch b/pkgs/servers/web-apps/matomo/change-path-geoip2-4.x.patch
new file mode 100644
index 000000000000..5e3b32f2ef8c
--- /dev/null
+++ b/pkgs/servers/web-apps/matomo/change-path-geoip2-4.x.patch
@@ -0,0 +1,10 @@
+--- a/plugins/GeoIp2/config/config.php
++++ b/plugins/GeoIp2/config/config.php
+@@ -1,6 +1,6 @@
+ <?php
+ 
+ return [
+-    'path.geoip2' => DI\string('{path.root}/misc/'),
++    'path.geoip2' => PIWIK_USER_PATH . '/misc/',
+     'geopip2.ispEnabled' => true
+ ];
diff --git a/pkgs/servers/web-apps/matomo/change-path-geoip2-5.x.patch b/pkgs/servers/web-apps/matomo/change-path-geoip2-5.x.patch
new file mode 100644
index 000000000000..601e0815cb6e
--- /dev/null
+++ b/pkgs/servers/web-apps/matomo/change-path-geoip2-5.x.patch
@@ -0,0 +1,10 @@
+--- a/plugins/GeoIp2/config/config.php
++++ b/plugins/GeoIp2/config/config.php
+@@ -1,6 +1,6 @@
+ <?php
+ 
+ return [
+-    'path.geoip2' => Piwik\DI::string('{path.root}/misc/'),
++    'path.geoip2' => PIWIK_USER_PATH . '/misc/',
+     'geopip2.ispEnabled' => true
+ ];
diff --git a/pkgs/servers/web-apps/matomo/change-path-geoip2.patch b/pkgs/servers/web-apps/matomo/change-path-geoip2.patch
deleted file mode 100644
index 0731e64fefd0..000000000000
--- a/pkgs/servers/web-apps/matomo/change-path-geoip2.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/plugins/GeoIp2/config/config.php
-+++ b/plugins/GeoIp2/config/config.php
-@@ -1,6 +1,6 @@
- <?php
- 
- return [
--    'path.geoip2' => DI\string('{path.root}/misc/'),
-+    'path.geoip2' => PIWIK_USER_PATH . '/misc/',
-     'geopip2.ispEnabled' => true
- ];
-\ Pas de fin de ligne à la fin du fichier
diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
index 43ba042eb37a..4f0d02b67005 100644
--- a/pkgs/servers/web-apps/matomo/default.nix
+++ b/pkgs/servers/web-apps/matomo/default.nix
@@ -7,11 +7,11 @@ let
       hash = "sha256-XnfiprGLqFQqPk30gcAVLdBZ3pYMSdBPfnicm7V1PSc=";
     };
     matomo-beta = {
-      version = "4.14.3";
+      version = "5.0.0";
       # `beta` examples: "b1", "rc1", null
       # when updating: use null if stable version is >= latest beta or release candidate
-      beta = "b6";
-      hash = "sha256-WGyGoTugxHgB2by1F57PQhyqQRjoKBCvwFBZvpsHwZg=";
+      beta = "rc3";
+      hash = "sha256-Q5GB4i0ew6+tr8Bsm9PYkzJ8U6DmVPwG2QCi8CTge5E=";
     };
   };
   common = pname: { version, hash, beta ? null }:
@@ -39,10 +39,11 @@ let
           # TODO: is upstream interested in this?
           # -> discussion at https://github.com/matomo-org/matomo/issues/12646
           ./make-localhost-default-database-host.patch
-
           # This changes the default config for path.geoip2 so that it doesn't point
           # to the nix store.
-          ./change-path-geoip2.patch
+          (if lib.versionOlder version "5.0"
+           then ./change-path-geoip2-4.x.patch
+           else ./change-path-geoip2-5.x.patch)
         ];
 
         # this bootstrap.php adds support for getting PIWIK_USER_PATH
