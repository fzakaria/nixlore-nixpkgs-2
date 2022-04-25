From: "Armeen Mahdian" <mahdianarmeen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fmsynth: remove
Date: Mon, 25 Apr 2022 15:22:55 +0000
Message-ID: <170277.patch.22188b647031@nixpkgs.nixlore.dev>
In-Reply-To: <170277@nixpkgs.nixlore.dev>
References: <170277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170277/commits/22188b647031ea6f8a701be17fd2adf87951912c
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/fmsynth/default.nix | 49 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 1 insertion(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/audio/fmsynth/default.nix

diff --git a/pkgs/applications/audio/fmsynth/default.nix b/pkgs/applications/audio/fmsynth/default.nix
deleted file mode 100644
index 57b4bec50adb..000000000000
--- a/pkgs/applications/audio/fmsynth/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, gtkmm2, lv2, lvtk, pkg-config }:
-stdenv.mkDerivation {
-  pname = "fmsynth-unstable";
-  version = "2015-02-07";
-  src = fetchFromGitHub {
-    owner = "Themaister";
-    repo = "libfmsynth";
-    rev = "9ffa1d2fea287f1209b210d2dbde2f0f60f37176";
-    sha256 = "1bk0bpr069hzx2508rgfbwpxiqgr7dmdkhqdywmd2i4rmibgrm1q";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ gtkmm2 lv2 lvtk ];
-
-  buildPhase = ''
-    cd lv2
-    substituteInPlace GNUmakefile --replace "/usr/lib/lv2" "$out/lib/lv2"
-    make  SIMD=0
-  '';
-
-  preInstall = "mkdir -p $out/lib/lv2";
-
-  meta = {
-    description = "a flexible 8 operator FM synthesizer for LV2";
-    longDescription = ''
-      The synth core supports:
-
-      - Arbitrary amounts of polyphony
-      - 8 operators
-      - No fixed "algorithms"
-      - Arbitrary modulation, every operator can modulate any other operator, even itself
-      - Arbitrary carrier selection, every operator can be a carrier
-      - Sine LFO, separate LFO per voice, modulates amplitude and frequency of operators
-      - Envelope per operator
-      - Carrier stereo panning
-      - Velocity sensitivity per operator
-      - Mod wheel sensitivity per operator
-      - Pitch bend
-      - Keyboard scaling
-      - Sustain, sustained keys can overlap each other for a very rich sound
-      - Full floating point implementation optimized for SIMD
-      - Hard real-time constraints
-    '';
-    homepage = "https://github.com/Themaister/libfmsynth";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.magnetophon ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3522b805e304..5e392e1262d1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -395,6 +395,7 @@ mapAliases ({
   flutter-dev = throw "Non-stable versions of Flutter have been removed. You can use flutterPackages.mkFlutter to generate a package for other Flutter versions"; # Added 2020-01-15
   flvtool2 = throw "flvtool2 has been removed"; # Added 2020-11-03
   fme = throw "fme was removed, because it is old and uses Glade, a discontinued library"; # Added 2022-01-26
+  fmsynth = throw "fmsynth has been removed: abandoned by upstream"; # Added 2022-04-25
   foldingathome = fahclient; # Added 2020-09-03
   font-awesome-ttf = throw "'font-awesome-ttf' has been renamed to/replaced by 'font-awesome'"; # Converted to throw 2022-02-22
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17451a6c98f8..07bd0d2b8a47 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26022,8 +26022,6 @@ with pkgs;
 
   fmit = libsForQt5.callPackage ../applications/audio/fmit { };
 
-  fmsynth = callPackage ../applications/audio/fmsynth { };
-
   fnc = callPackage ../applications/version-management/fnc { };
 
   focuswriter = libsForQt5.callPackage ../applications/editors/focuswriter { };
