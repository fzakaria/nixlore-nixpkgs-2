From: "Daniel Hancock" <dhancock@camelot.network>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/7]_flatpak:_1.14.1_=E2=86=92_1.14.2?=
Date: Mon, 10 Apr 2023 21:53:46 +0000
Message-ID: <225643.patch.d5253ef54761@nixpkgs.nixlore.dev>
In-Reply-To: <225643@nixpkgs.nixlore.dev>
References: <225643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225643/commits/d5253ef54761b5fc8c4a1fa486dc5fcf659f9630
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is mainly a bug fix release, see more here: https://github.com/flatpak/flatpak/releases/tag/1.14.2
(cherry picked from commit 2dd58d648775b7efb1b5d09ca47fa61a1250a92c)
---
 pkgs/development/libraries/flatpak/default.nix         |  4 ++--
 .../development/libraries/flatpak/unset-env-vars.patch | 10 +++++-----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/flatpak/default.nix b/pkgs/development/libraries/flatpak/default.nix
index a45e6767b954..0b04feee3591 100644
--- a/pkgs/development/libraries/flatpak/default.nix
+++ b/pkgs/development/libraries/flatpak/default.nix
@@ -54,14 +54,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flatpak";
-  version = "1.14.1";
+  version = "1.14.2";
 
   # TODO: split out lib once we figure out what to do with triggerdir
   outputs = [ "out" "dev" "man" "doc" "devdoc" "installedTests" ];
 
   src = fetchurl {
     url = "https://github.com/flatpak/flatpak/releases/download/${finalAttrs.version}/flatpak-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-CjyCM0MBjMWJhrbIJUVgnIzb8Pul8B2IMHvRSstd058="; # Taken from https://github.com/flatpak/flatpak/releases/
+    sha256 = "sha256-yAcR6s9CqZB49jlqplVV3Wv3PuxjF3a3np17cmK293Q="; # Taken from https://github.com/flatpak/flatpak/releases/
   };
 
   patches = [
diff --git a/pkgs/development/libraries/flatpak/unset-env-vars.patch b/pkgs/development/libraries/flatpak/unset-env-vars.patch
index 6b8017684d45..ffefdd6ed621 100644
--- a/pkgs/development/libraries/flatpak/unset-env-vars.patch
+++ b/pkgs/development/libraries/flatpak/unset-env-vars.patch
@@ -1,11 +1,11 @@
 diff --git a/common/flatpak-run.c b/common/flatpak-run.c
-index 146c4f87..bcdad2bc 100644
+index d35b4652..b4bb4a44 100644
 --- a/common/flatpak-run.c
 +++ b/common/flatpak-run.c
-@@ -1710,6 +1710,7 @@ static const ExportData default_exports[] = {
-   {"GST_PTP_HELPER", NULL},
-   {"GST_PTP_HELPER_1_0", NULL},
-   {"GST_INSTALL_PLUGINS_HELPER", NULL},
+@@ -1899,6 +1899,7 @@ static const ExportData default_exports[] = {
+   {"KRB5CCNAME", NULL},
+   {"XKB_CONFIG_ROOT", NULL},
+   {"GIO_EXTRA_MODULES", NULL},
 +  {"GDK_PIXBUF_MODULE_FILE", NULL},
  };
  
