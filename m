From: =?utf-8?q?Tristan_Dani=C3=ABl_Maat?= <tm@tlater.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] WIP: Add librewolf
Date: Tue, 31 Aug 2021 22:58:08 +0000
Message-ID: <136343.patch.968222472f07@nixpkgs.nixlore.dev>
In-Reply-To: <136343@nixpkgs.nixlore.dev>
References: <136343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136343/commits/968222472f075bdf7ce6825ac7a7d7ed45c8dfa4
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/common.nix    |  9 +-
 .../networking/browsers/firefox/packages.nix  | 97 ++++++++++++++++++-
 .../networking/browsers/firefox/wrapper.nix   |  7 ++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 111 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index fdd4dbb9b1da..40ff7818cac9 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -1,6 +1,8 @@
 { pname, version, meta, updateScript ? null
 , binaryName ? "firefox", application ? "browser"
-, src, unpackPhase ? null, patches ? []
+, src, unpackPhase ? null, postUnpack ? null, patches ? []
+, allowOfficialBranding ? true
+, extraLib ? null
 , extraNativeBuildInputs ? [], extraConfigureFlags ? [], extraMakeFlags ? [], tests ? [] }:
 
 { lib, stdenv, pkg-config, pango, perl, python3, zip
@@ -69,7 +71,7 @@
 # > Therefor, as long as you keep the patch queue sane and you don't alter
 # > the experience of Firefox users, you won't have any issues using the
 # > official branding.
-, enableOfficialBranding ? true
+, enableOfficialBranding ? allowOfficialBranding
 }:
 
 assert stdenv.cc.libc or null != null;
@@ -132,7 +134,7 @@ buildStdenv.mkDerivation ({
   name = "${pname}-unwrapped-${version}";
   inherit version;
 
-  inherit src unpackPhase meta;
+  inherit src unpackPhase postUnpack meta;
 
   patches = [
   ] ++
@@ -364,6 +366,7 @@ buildStdenv.mkDerivation ({
     inherit version;
     inherit alsaSupport;
     inherit pipewireSupport;
+    inherit extraLib;
     inherit nspr;
     inherit ffmpegSupport;
     inherit gssSupport;
diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index ac4a9f9c0e72..37d53d1616bb 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, callPackage, fetchurl, fetchpatch, nixosTests }:
+{ stdenv, lib, callPackage, fetchurl, fetchFromGitLab, fetchpatch, nixosTests }:
 
 let
   common = opts: callPackage (import ./common.nix opts) {};
@@ -79,4 +79,99 @@ rec {
       versionSuffix = "esr";
     };
   };
+
+  librewolf = let
+    inherit (builtins) attrNames filter readDir;
+    inherit (lib) hasSuffix;
+    lwRelease = "1";
+    lwPatchesTag = "v${firefox.version}-${lwRelease}";
+    lwSettingsTag = "1.6";
+    lwPatches = fetchFromGitLab {
+      group = "librewolf-community";
+      owner = "browser";
+      repo = "common";
+      rev = lwPatchesTag;
+      sha256 = "Uzm3wYewVyFOKHnXAw28bOuCHTR/kiHQvQpLG7a1Xhw=";
+    };
+    lwSettings = fetchFromGitLab {
+      owner = "librewolf-community";
+      repo = "settings";
+      rev = lwSettingsTag;
+      sha256 = "lG8OmDUkkaG9imCj6H/aqEVCca8AG4PW3A9LKQ2x3b8=";
+    };
+  in common rec {
+    pname = "librewolf";
+    version = firefox.version;
+    src = firefox.src;
+
+    # TODO: Maybe force override this in extraConfigureFlags and
+    #       extraMakeFlags instead of modifying `common.nix`.
+    allowOfficialBranding = false;
+    binaryName = "librewolf";
+
+    # Adapted from
+    # https://gitlab.com/librewolf-community/browser/arch/-/blob/master/PKGBUILD#L48
+    # for now; except for --disable-updater and --enable-release.
+    #
+    # None of these are set by the `common` function, but most of
+    # these are integral to what librewolf does (disable telemetry and
+    # pre-installed addons ala pocket, as well as the actual
+    # branding).
+    #
+    # It'd be nice if this were more centralized, see
+    # https://gitlab.com/librewolf-community/browser/common/-/issues/37
+    extraConfigureFlags = [
+      "--enable-hardening"
+      "--enable-rust-simd"
+      "--enable-update-channel=release"
+      "--with-app-name=librewolf"
+      "--with-app-basename=LibreWolf"
+      "--with-branding=browser/branding/librewolf"
+      "--with-distribution-id=io.gitlab.librewolf-community"
+      "--with-unsigned-addon-scopes=app,system"
+      "--allow-addon-sideload"
+      "--disable-crashreporter"
+    ];
+    extraMakeFlags = [
+      "MOZ_REQUIRE_SIGNING=0"
+      "MOZ_CRASHREPORTER=0"
+      "MOZ_DATA_REPORTING=0"
+      "MOZ_SERVICES_HEALTHREPORT=0"
+      "MOZ_TELEMETRY_REPORTING=0"
+    ];
+
+    postUnpack = ''
+      cp -r ${lwPatches}/source_files/browser "$sourceRoot"
+      chmod -R u+w "$sourceRoot/browser"
+    '';
+
+    patches = let
+      readSubdir = subdir:
+        filter (hasSuffix ".patch")
+        (map (path: "${lwPatches}/${subdir}/${path}")
+          (attrNames (readDir "${lwPatches}/${subdir}")));
+    in (readSubdir "patches") ++ (readSubdir "patches/sed-patches") ++ [
+      # An additional patch to fix a wayland compilation issue
+      # that librewolf tickles out
+      (fetchpatch {
+        name = "fix-wayland-build.patch";
+        sha256 = "sha256-LcWx1PvUHvGf6ArNIYkAd2ucbqFbf7pw+VKATjok8wo=";
+        url =
+          "https://aur.archlinux.org/cgit/aur.git/plain/fix-wayland-build.patch?h=c6dd893ec36daa57e80759ed364b55c51c1ea5ea";
+      })
+    ];
+
+    extraLib = lwSettings;
+
+    meta = {
+      description =
+        "A fork of Firefox, focused on privacy, security and freedom.";
+      homepage = "https://librewolf-community.gitlab.io/";
+      # maintainers = with lib.maintainers; [ tlater ];
+      platforms = lib.platforms.unix;
+      badPlatforms = lib.platforms.darwin;
+      broken = stdenv.buildPlatform.is32bit;
+      license = lib.licenses.mpl20;
+    };
+  };
 }
diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index aa6f7da503fb..b04f6830e2e3 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -340,6 +340,13 @@ let
         #   END EXTRA PREF CHANGES  #
         #                           #
         #############################
+      '' + lib.optionalString (! (isNull browser.extraLib)) ''
+        # additional files included from forks; ensure policies.json,
+        # prefs and mozilla.cfg are still set up correctly.
+        #
+        # TODO: This is a band-aid for librewolf, we should design the
+        # whole wrapper better for this use case.
+        cp -r ${browser.extraLib}/* "$out/lib/${libName}/"
       '';
 
       preferLocalBuild = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8d0543b3046..daa8d9cd3856 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24681,6 +24681,8 @@ with pkgs;
   firefox-wayland = wrapFirefox firefox-unwrapped { forceWayland = true; };
   firefox-esr-78 = wrapFirefox firefox-esr-78-unwrapped { };
   firefox-esr-91 = wrapFirefox firefox-esr-91-unwrapped { };
+  librewolf-unwrapped = firefoxPackages.librewolf;
+  librewolf = wrapFirefox librewolf-unwrapped { libName = "librewolf"; };
 
   firefox-esr = firefox-esr-78;
   firefox-esr-unwrapped = firefoxPackages.firefox-esr-78;
