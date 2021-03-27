From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] nixos/nextcloud: review fixes
Date: Sat, 27 Mar 2021 18:57:28 +0000
Message-ID: <117827.patch.da0234e2c602@nixpkgs.nixlore.dev>
In-Reply-To: <117827@nixpkgs.nixlore.dev>
References: <117827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117827/commits/da0234e2c602aeec0b308d5beaa38362eb2e68d5
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 2 +-
 nixos/modules/services/web-apps/nextcloud.xml | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 29fa373044ce..cd825ee70287 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -387,7 +387,7 @@ in {
           possible, but an upgrade from 18 to 19).
         '')
         ++ (optional (versionOlder cfg.package.version "21") ''
-          The latest Nextcloud release is v20 which can be installed by setting
+          The latest Nextcloud release is v21 which can be installed by setting
           `services.nextcloud.package` to `pkgs.nextcloud21`. Please note that if you're
           on `pkgs.nextcloud19`, you'll have to install `pkgs.nextcloud20` first.
         '');
diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
index e1a53f629196..45f34073fc0a 100644
--- a/nixos/modules/services/web-apps/nextcloud.xml
+++ b/nixos/modules/services/web-apps/nextcloud.xml
@@ -12,7 +12,8 @@
  </para>
  <para>
   The current default by NixOS is <package>nextcloud19</package> though it's recommended
-  to upgrade to the latest version, <package>nextcloud21</package>.
+  to upgrade to the latest version, <package>nextcloud21</package>. Please note that it's necessary
+  to install <package>nextcloud20</package> first!
  </para>
  <section xml:id="module-services-nextcloud-basic-usage">
   <title>Basic usage</title>
