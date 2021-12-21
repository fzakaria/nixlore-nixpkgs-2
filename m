From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wingpanel-indicator-ayatana: unstable-2021-12-01 -> unstable-2021-12-18
Date: Tue, 21 Dec 2021 02:19:50 +0000
Message-ID: <151495.patch.f6c0ce5e4ab9@nixpkgs.nixlore.dev>
In-Reply-To: <151495@nixpkgs.nixlore.dev>
References: <151495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151495/commits/f6c0ce5e4ab9d0eb0bf77510c49de7e61de40920
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit faa933d4c023055faac40d83dd80ee230eaf678e)
---
 .../wingpanel-indicator-ayatana/default.nix      |  9 +++------
 .../fix-indicator-dir.patch                      | 16 ----------------
 2 files changed, 3 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/desktops/pantheon/third-party/wingpanel-indicator-ayatana/fix-indicator-dir.patch

diff --git a/pkgs/desktops/pantheon/third-party/wingpanel-indicator-ayatana/default.nix b/pkgs/desktops/pantheon/third-party/wingpanel-indicator-ayatana/default.nix
index 6acb1fe36f44..6e3fbf5777bc 100644
--- a/pkgs/desktops/pantheon/third-party/wingpanel-indicator-ayatana/default.nix
+++ b/pkgs/desktops/pantheon/third-party/wingpanel-indicator-ayatana/default.nix
@@ -14,19 +14,16 @@
 
 stdenv.mkDerivation rec {
   pname = "wingpanel-indicator-ayatana";
-  version = "unstable-2021-12-01";
+  version = "unstable-2021-12-18";
 
   src = fetchFromGitHub {
     owner = "Lafydev";
     repo = pname;
-    rev = "53dc05919cdba772c787620a4bee5821e38c53cd";
-    sha256 = "sha256-T0OHzqENyeAr0pvXUaRMwF1RpwKVyDAF5P5G9S28COU=";
+    rev = "5749f753ca64ce58232a46b9045949b3f8219827";
+    sha256 = "sha256-kuEVw62IDTyC3hRRcWv2RihPOohGqEt8YLr44SurwPM=";
   };
 
   patches = [
-    # Fixes install path for wingpanel indicator
-    # https://github.com/Lafydev/wingpanel-indicator-ayatana/pull/30
-    ./fix-indicator-dir.patch
     # Tells the indicator the path for libapplication.so
     (substituteAll {
       src = ./fix-libapplication-dir.patch;
diff --git a/pkgs/desktops/pantheon/third-party/wingpanel-indicator-ayatana/fix-indicator-dir.patch b/pkgs/desktops/pantheon/third-party/wingpanel-indicator-ayatana/fix-indicator-dir.patch
deleted file mode 100644
index e6f71558e3e4..000000000000
--- a/pkgs/desktops/pantheon/third-party/wingpanel-indicator-ayatana/fix-indicator-dir.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/meson.build b/meson.build
-index 4aeab2b..dc44e6c 100644
---- a/meson.build
-+++ b/meson.build
-@@ -25,8 +25,10 @@ dependencies = {
-     'wingpanel': wingpanel
- }
- 
-+libdir = join_paths(get_option('prefix'), get_option('libdir'))
-+
- indicator_name = 'ayatana'
--indicator_dir  = dependencies['wingpanel'].get_pkgconfig_variable('indicatorsdir')
-+indicator_dir  = dependencies['wingpanel'].get_pkgconfig_variable('indicatorsdir', define_variable: ['libdir', libdir])
- 
- # ----------------------------------------------------------------------------------------------------------------------
- # Bindings:
