From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] decibels: migrate to typescript 7
Date: Sun, 06 Sep 2026 14:15:07 +0000
Message-ID: <560563.patch.7bda4ce5c487@nixpkgs.nixlore.dev>
In-Reply-To: <560563@nixpkgs.nixlore.dev>
References: <560563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560563/commits/7bda4ce5c48761a2e438fbab1b7a590811dcaebb
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/decibels/package.nix |  8 ++-
 pkgs/by-name/de/decibels/ts7.patch   | 91 ++++++++++++++++++++++++++++
 2 files changed, 97 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/de/decibels/ts7.patch

diff --git a/pkgs/by-name/de/decibels/package.nix b/pkgs/by-name/de/decibels/package.nix
index 918925d5a6b2..885a729db5e9 100644
--- a/pkgs/by-name/de/decibels/package.nix
+++ b/pkgs/by-name/de/decibels/package.nix
@@ -11,7 +11,7 @@
   meson,
   ninja,
   pkg-config,
-  typescript_5,
+  typescript_7,
   wrapGAppsHook4,
   gnome,
 }:
@@ -24,6 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-mme6FN8jUXyEn8/ep2THOiQeWQVSmbEl6YrqsqeAGtU=";
   };
 
+  patches = [
+    ./ts7.patch
+  ];
+
   nativeBuildInputs = [
     appstream
     blueprint-compiler
@@ -31,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    typescript_5
+    typescript_7
     wrapGAppsHook4
   ];
 
diff --git a/pkgs/by-name/de/decibels/ts7.patch b/pkgs/by-name/de/decibels/ts7.patch
new file mode 100644
index 000000000000..fbcc735984fc
--- /dev/null
+++ b/pkgs/by-name/de/decibels/ts7.patch
@@ -0,0 +1,91 @@
+diff --git a/gi-types/gobject2.d.ts b/gi-types/gobject2.d.ts
+index 8a7d8bc..7d41e7a 100644
+--- a/gi-types/gobject2.d.ts
++++ b/gi-types/gobject2.d.ts
+@@ -929,7 +929,7 @@ export class Object {
+         target_property: string,
+         flags: BindingFlags,
+         transform_to: Closure,
+-        transform_from: Closure
++        transform_from: Closure | null
+     ): Binding;
+     force_floating(): void;
+     freeze_notify(): void;
+diff --git a/src/playback-rate-button.ts b/src/playback-rate-button.ts
+index afef452..de6b233 100644
+--- a/src/playback-rate-button.ts
++++ b/src/playback-rate-button.ts
+@@ -36,7 +36,6 @@ export class APPlaybackRateButton extends Adw.Bin {
+       GObject.BindingFlags.SYNC_CREATE,
+     );
+ 
+-    // @ts-expect-error GObject.BindingTransformFunc return arguments are not correctly typed
+     window.stream.bind_property_full(
+       "rate",
+       this._label,
+diff --git a/src/player.ts b/src/player.ts
+index 2f92b0a..5c7662b 100644
+--- a/src/player.ts
++++ b/src/player.ts
+@@ -68,7 +68,6 @@ export class APPlayerState extends Adw.Bin {
+       widget.set_direction(Gtk.TextDirection.LTR);
+     }
+ 
+-    // @ts-expect-error GObject.BindingTransformFunc return arguments are not correctly typed
+     window.stream.bind_property_full(
+       "duration",
+       this._duration_label,
+@@ -80,7 +79,6 @@ export class APPlayerState extends Adw.Bin {
+       null,
+     );
+ 
+-    // @ts-expect-error GObject.BindingTransformFunc return arguments are not correctly typed
+     window.stream.bind_property_full(
+       "timestamp",
+       this._timestamp_label,
+@@ -105,7 +103,6 @@ export class APPlayerState extends Adw.Bin {
+       },
+     );
+ 
+-    // @ts-expect-error GObject.BindingTransformFunc return arguments are not correctly typed
+     window.stream.bind_property_full(
+       "playing",
+       this._playback_image,
+@@ -117,7 +114,6 @@ export class APPlayerState extends Adw.Bin {
+       null,
+     );
+ 
+-    // @ts-expect-error GObject.BindingTransformFunc return arguments are not correctly typed
+     window.stream.bind_property_full(
+       "playing",
+       this._playback_button,
+@@ -129,7 +125,6 @@ export class APPlayerState extends Adw.Bin {
+       null,
+     );
+ 
+-    // @ts-expect-error GObject.BindingTransformFunc return arguments are not correctly typed
+     window.stream.bind_property_full(
+       "timestamp",
+       this._waveform,
+diff --git a/tsconfig.json b/tsconfig.json
+index 4c4ea15..8443264 100644
+--- a/tsconfig.json
++++ b/tsconfig.json
+@@ -9,13 +9,12 @@
+     "checkJs": true,
+     "outDir": "_build/tsc-out",
+     "strict": true,
+-    "moduleResolution": "node",
+-    "baseUrl": ".",
++    "rootDir": "./src",
+     "paths": {
+       "*": [
+-        "*",
+-        "types",
+-        "gi-types"
++        "./*",
++        "./types",
++        "./gi-types"
+       ]
+     },
+     "typeRoots": [
