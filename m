From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] mepo: add geoclueSupport?false
Date: Thu, 01 Sep 2022 20:20:41 +0000
Message-ID: <189344.patch.8981daa3a8a8@nixpkgs.nixlore.dev>
In-Reply-To: <189344@nixpkgs.nixlore.dev>
References: <189344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189344/commits/8981daa3a8a8b325c0e331e0b972b0a109b3beb9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mepo/default.nix       | 11 ++++++++
 ...r-location-to-geoclue-without-asking.patch | 26 +++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/misc/mepo/dont-report-user-location-to-geoclue-without-asking.patch

diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
index d906de63c294..a8270956092d 100644
--- a/pkgs/applications/misc/mepo/default.nix
+++ b/pkgs/applications/misc/mepo/default.nix
@@ -17,6 +17,9 @@
 , bemenu
 , withX11 ? false
 
+# transmits user's location without asking first
+, geoclueSupport ? false , geoclue2
+
 # transmits user's location without asking first
 , reportLocationToMozilla ? false
 
@@ -41,16 +44,24 @@ in stdenv.mkDerivation rec {
   buildInputs = [
     curl SDL2 SDL2_gfx SDL2_image SDL2_ttf inconsolata-nerdfont jq ncurses
   ] ++ menuInputs
+    ++ lib.optional geoclueSupport geoclue2
     ++ lib.optional gpsdSupport gpsd;
 
   patches = lib.optionals (!reportLocationToMozilla) [
     ./dont-report-user-location-to-mozilla-without-asking.patch
+  ] ++ lib.optionals (!geoclueSupport) [
+    ./dont-report-user-location-to-geoclue-without-asking.patch
   ];
 
   postPatch = lib.optionalString gpsdSupport ''
     substituteInPlace \
       scripts/mepo_ui_menu_user_pin_updater.sh \
       --replace gpspipe ${gpsd}/bin/gpspipe
+  '' + lib.optionalString geoclueSupport ''
+    substituteInPlace \
+      scripts/mepo_ui_menu_user_pin_updater.sh \
+      --replace /usr/libexec/geoclue-2.0/demos/ \
+                ${geoclue2}/libexec/geoclue-2.0/demos/
   '';
 
   preBuild = ''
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
