From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mepo: add reportLocationToMozilla?false flag
Date: Thu, 01 Sep 2022 20:20:40 +0000
Message-ID: <189344.patch.3fe2f35f1a94@nixpkgs.nixlore.dev>
In-Reply-To: <189344@nixpkgs.nixlore.dev>
References: <189344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189344/commits/3fe2f35f1a94662aae312a7b97f8ca6971761019
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mepo 0.5 silently reports the user's location to Mozilla without
asking first.  Let's disable this by default.

This has been reported to upstream with a request for a build-time
flag so we can drop the patch:

  https://todo.sr.ht/~mil/mepo-tickets/41
---
 pkgs/applications/misc/mepo/default.nix       |  7 +++++++
 ...r-location-to-mozilla-without-asking.patch | 20 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/misc/mepo/dont-report-user-location-to-mozilla-without-asking.patch

diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
index 3edf5596eb87..d906de63c294 100644
--- a/pkgs/applications/misc/mepo/default.nix
+++ b/pkgs/applications/misc/mepo/default.nix
@@ -17,6 +17,9 @@
 , bemenu
 , withX11 ? false
 
+# transmits user's location without asking first
+, reportLocationToMozilla ? false
+
 , gpsdSupport ? true , gpsd
 }:
 
@@ -40,6 +43,10 @@ in stdenv.mkDerivation rec {
   ] ++ menuInputs
     ++ lib.optional gpsdSupport gpsd;
 
+  patches = lib.optionals (!reportLocationToMozilla) [
+    ./dont-report-user-location-to-mozilla-without-asking.patch
+  ];
+
   postPatch = lib.optionalString gpsdSupport ''
     substituteInPlace \
       scripts/mepo_ui_menu_user_pin_updater.sh \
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
