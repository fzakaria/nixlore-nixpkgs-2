From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mepo: gpsdSupport; don't leak user location to mozilla/geoclue without asking
Date: Thu, 01 Sep 2022 20:26:43 +0000
Message-ID: <189345.patch.bcd86d1001e3@nixpkgs.nixlore.dev>
In-Reply-To: <189345@nixpkgs.nixlore.dev>
References: <189345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189345/commits/bcd86d1001e3d34e5411a4de0ffa6ceceb4480da
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds `gpsd` as an optional dependency and points mepo's
scripts' `gpspipe` to the correct path.

This patch also makes silent reporting of the user's location to
Mozilla and geoclue opt-in rather than opt-out; this issue has been
reported upstream to request a build flag so we don't have to use
patches:

  https://todo.sr.ht/~mil/mepo-tickets/41
---
 pkgs/applications/misc/mepo/default.nix       | 25 +++++++++++++++++-
 ...r-location-to-geoclue-without-asking.patch | 26 +++++++++++++++++++
 ...r-location-to-mozilla-without-asking.patch | 20 ++++++++++++++
 3 files changed, 70 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/misc/mepo/dont-report-user-location-to-geoclue-without-asking.patch
 create mode 100644 pkgs/applications/misc/mepo/dont-report-user-location-to-mozilla-without-asking.patch

diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
index 1afcd3c3f1a7..0c26dad2cad2 100644
--- a/pkgs/applications/misc/mepo/default.nix
+++ b/pkgs/applications/misc/mepo/default.nix
@@ -16,6 +16,14 @@
 , xdotool
 , bemenu
 , withX11 ? false
+
+# transmits user's location without asking first
+, geoclueSupport ? false , geoclue2
+
+# transmits user's location without asking first
+, reportLocationToMozilla ? false
+
+, gpsdSupport ? true , gpsd
 }:
 
 let
@@ -35,7 +43,22 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [
     curl SDL2 SDL2_gfx SDL2_image SDL2_ttf inconsolata-nerdfont jq ncurses
-  ] ++ menuInputs;
+  ] ++ menuInputs
+  ++ lib.optionals geoclueSupport [
+    geoclue2
+  ] ++ lib.optionals gpsdSupport [
+    gpsd
+  ];
+
+  patches = lib.optionals (!geoclueSupport) [
+    ./dont-report-user-location-to-geoclue-without-asking.patch
+  ] ++ lib.optionals (!reportLocationToMozilla) [
+    ./dont-report-user-location-to-mozilla-without-asking.patch
+  ];
+
+  postPatch = lib.optionalString gpsdSupport ''
+    substituteInPlace scripts/mepo_ui_menu_user_pin_updater.sh --replace gpspipe ${gpsd}/bin/gpspipe
+  '';
 
   preBuild = ''
     export HOME=$TMPDIR
diff --git a/pkgs/applications/misc/mepo/dont-report-user-location-to-geoclue-without-asking.patch b/pkgs/applications/misc/mepo/dont-report-user-location-to-geoclue-without-asking.patch
new file mode 100644
index 000000000000..e13857acb965
--- /dev/null
+++ b/pkgs/applications/misc/mepo/dont-report-user-location-to-geoclue-without-asking.patch
@@ -0,0 +1,26 @@
+diff --git a/scripts/mepo_ui_menu_user_pin_updater.sh b/scripts/mepo_ui_menu_user_pin_updater.sh
+index a307334..4d059f0 100755
+--- a/scripts/mepo_ui_menu_user_pin_updater.sh
++++ b/scripts/mepo_ui_menu_user_pin_updater.sh
+@@ -14,20 +14,7 @@ coordsviamls() {
+ }
+ 
+ coordsviageoclue() {
+-  supportsgeoclue || return 1
+-
+-  /usr/libexec/geoclue-2.0/demos/agent > /dev/null &
+-  AGENTPID=$!
+-  LATLON="$(
+-          ( /usr/libexec/geoclue-2.0/demos/where-am-i -t 10 & ) |
+-          grep -E "Latitude|Longitude:" -m2 |
+-          cut -d: -f2 |
+-          tr -d "° " |
+-          tr "\n" " "
+-  )"
+-  kill -9 $AGENTPID
+-  pkill -9 -f where-am-i
+-  echo "$LATLON"
++  echo ""
+ }
+ 
+ supportsgeoclue() {
diff --git a/pkgs/applications/misc/mepo/dont-report-user-location-to-mozilla-without-asking.patch b/pkgs/applications/misc/mepo/dont-report-user-location-to-mozilla-without-asking.patch
new file mode 100644
index 000000000000..0e3865d4657b
--- /dev/null
+++ b/pkgs/applications/misc/mepo/dont-report-user-location-to-mozilla-without-asking.patch
@@ -0,0 +1,20 @@
+diff --git a/scripts/mepo_ui_menu_user_pin_updater.sh b/scripts/mepo_ui_menu_user_pin_updater.sh
+index a307334..5fe9d53 100755
+--- a/scripts/mepo_ui_menu_user_pin_updater.sh
++++ b/scripts/mepo_ui_menu_user_pin_updater.sh
+@@ -3,14 +3,7 @@ DISPLAYNAME=" Location Pin: Center on user location"
+ HOTKEY=x
+ 
+ coordsviamls() {
+-  MLSKEY=9a418f3c-364a-418a-85e8-1bde733f0c88
+-  MLSRESULT="$(
+-    # TODO: MLS supports POST buffer with network names -- scrape from nmcli
+-    curl "https://location.services.mozilla.com/v1/geolocate?key=$MLSKEY"
+-  )"
+-  LAT="$(echo "$MLSRESULT" | jq '.location.lat')"
+-  LON="$(echo "$MLSRESULT" | jq '.location.lng')"
+-  echo "$LAT $LON"
++  echo ""
+ }
+ 
+ coordsviageoclue() {
