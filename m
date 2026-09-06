From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-weather: migrate to typescript 7
Date: Sun, 06 Sep 2026 14:04:14 +0000
Message-ID: <560560.patch.9ee3b7a57b28@nixpkgs.nixlore.dev>
In-Reply-To: <560560@nixpkgs.nixlore.dev>
References: <560560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560560/commits/9ee3b7a57b28f2fcfee396cff5a7d5ad84043035
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-weather/package.nix |  8 +++-
 pkgs/by-name/gn/gnome-weather/ts7.patch   | 54 +++++++++++++++++++++++
 2 files changed, 60 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-weather/ts7.patch

diff --git a/pkgs/by-name/gn/gnome-weather/package.nix b/pkgs/by-name/gn/gnome-weather/package.nix
index 8c53958f3e36..d551d5beccc1 100644
--- a/pkgs/by-name/gn/gnome-weather/package.nix
+++ b/pkgs/by-name/gn/gnome-weather/package.nix
@@ -17,7 +17,7 @@
   geoclue2,
   python3,
   gsettings-desktop-schemas,
-  typescript_5,
+  typescript_7,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,6 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-V951eGBfkfmrQAVRznc423UFvIj0KjPHDOenAWf9tRM=";
   };
 
+  patches = [
+    ./ts7.patch
+  ];
+
   nativeBuildInputs = [
     desktop-file-utils
     pkg-config
@@ -38,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     gobject-introspection
     gjs
-    typescript_5
+    typescript_7
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/gn/gnome-weather/ts7.patch b/pkgs/by-name/gn/gnome-weather/ts7.patch
new file mode 100644
index 000000000000..be0e420046a7
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-weather/ts7.patch
@@ -0,0 +1,54 @@
+diff --git a/src/app/thermometer.ts b/src/app/thermometer.ts
+index f39d426..3056f44 100644
+--- a/src/app/thermometer.ts
++++ b/src/app/thermometer.ts
+@@ -287,10 +287,10 @@ export class Thermometer extends Gtk.Widget {
+             GObject.BindingFlags.DEFAULT
+         );
+ 
+-        // @ts-expect-error ts-for-gir does not `bind_property_full` correctly. In GJS it actually returns a
+-        // tuple of [boolean, value] where the boolean is whether the transformation succeeded, and the value
+-        // is the transformed value.
+         this.bind_property_full(
++            // @ts-expect-error No overload matches this call. In GJS it actually returns a
++            // tuple of [boolean, value] where the boolean is whether the transformation succeeded, and the value
++            // is the transformed value.
+             'range',
+             this.lowLabel,
+             'label',
+@@ -301,8 +301,8 @@ export class Thermometer extends Gtk.Widget {
+             null
+         );
+ 
+-        // @ts-expect-error Same as the above.
+         this.bind_property_full(
++            // @ts-expect-error Same as the above.
+             'range',
+             this.highLabel,
+             'label',
+diff --git a/src/service/searchProvider.ts b/src/service/searchProvider.ts
+index 6db1563..4fb655c 100644
+--- a/src/service/searchProvider.ts
++++ b/src/service/searchProvider.ts
+@@ -22,7 +22,7 @@ import GWeather from 'gi://GWeather';
+ 
+ import * as Util from '../misc/util.js';
+ import {WeatherBackgroundService} from './main.js';
+-import {WorldModel} from 'src/shared/world.js';
++import {WorldModel} from '../shared/world.js';
+ 
+ type ResultMeta = {
+     name: GLib.Variant<'s'>;
+diff --git a/tsconfig.json b/tsconfig.json
+index 7fbd63b..f0fdc8b 100644
+--- a/tsconfig.json
++++ b/tsconfig.json
+@@ -3,7 +3,7 @@
+         "experimentalDecorators": true,
+         "strict": true,
+         "target": "ES2022",
+-        "baseUrl": ".",
++        "rootDir": "./src",
+         "moduleResolution": "bundler",
+         "module": "ES2022",
+         "lib": [
