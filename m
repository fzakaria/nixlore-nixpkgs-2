From: "Mihai Fufezan" <fufexan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunter: remove
Date: Fri, 29 Oct 2021 19:12:03 +0000
Message-ID: <143719.patch.58062db64e95@nixpkgs.nixlore.dev>
In-Reply-To: <143719@nixpkgs.nixlore.dev>
References: <143719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143719/commits/58062db64e959786d374b2812905e23caeb9d4a1
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reason: the program has been unmaintained for over a year. joshuto,
an alternative program, has been merged, so there's no reason to
keep hunter anymore.
---
 pkgs/applications/misc/hunter/default.nix | 77 -----------------------
 pkgs/top-level/all-packages.nix           |  4 --
 2 files changed, 81 deletions(-)
 delete mode 100644 pkgs/applications/misc/hunter/default.nix

diff --git a/pkgs/applications/misc/hunter/default.nix b/pkgs/applications/misc/hunter/default.nix
deleted file mode 100644
index 6c0c9b2955ab..000000000000
--- a/pkgs/applications/misc/hunter/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{ lib, stdenv, pkg-config, rustPlatform, fetchFromGitHub, fetchpatch
-, makeWrapper, glib, gst_all_1, CoreServices, IOKit, Security }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "hunter";
-  version = "2020-05-25-unstable";
-
-  src = fetchFromGitHub {
-    owner = "rabite0";
-    repo = "hunter";
-    rev = "355d9a3101f6d8dc375807de79e368602f1cb87d";
-    sha256 = "sha256-R2wNkG8bFP7X2pdlebHK6GD15qmD/zD3L0MwVthvzzQ=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "remove-dependencies-on-rust-nightly";
-      url = "https://github.com/06kellyjac/hunter/commit/a5943578e1ee679c8bc51b0e686c6dddcf74da2a.diff";
-      sha256 = "sha256-eOwBFfW5m8tPnu+whWY/53X9CaqiVj2WRr25G+Yy7qE=";
-    })
-    (fetchpatch {
-      name = "fix-accessing-core-when-moved-with-another-clone";
-      url = "https://github.com/06kellyjac/hunter/commit/2e95cc567c751263f8c318399f3c5bb01d36962a.diff";
-      sha256 = "sha256-yTzIXUw5qEaR2QZHwydg0abyZVXfK6fhJLVHBI7EAro=";
-    })
-    (fetchpatch {
-      name = "fix-resolve-breaking-changes-from-package-updates";
-      url = "https://github.com/06kellyjac/hunter/commit/2484f0db580bed1972fd5000e1e949a4082d2f01.diff";
-      sha256 = "sha256-K+WUxEr1eE68XejStj/JwQpMHlhkiOw6PmiSr1GO0kc=";
-    })
-  ];
-
-  cargoPatches = [
-    (fetchpatch {
-      name = "chore-cargo-update";
-      url = "https://github.com/06kellyjac/hunter/commit/b0be49a82191a4420b6900737901a71140433efd.diff";
-      sha256 = "sha256-ctxoDwyIJgEhMbMUfrjCTy2SeMUQqMi971szrqEOJeg=";
-    })
-    (fetchpatch {
-      name = "chore-cargo-upgrade-+-cargo-update";
-      url = "https://github.com/06kellyjac/hunter/commit/1b8de9248312878358afaf1dac569ebbccc4321a.diff";
-      sha256 = "sha256-+4DZ8SaKwKNmr2SEgJJ7KZBIctnYFMQFKgG+yCkbUv0=";
-    })
-  ];
-
-  RUSTC_BOOTSTRAP = 1;
-
-  nativeBuildInputs = [ makeWrapper pkg-config ];
-  buildInputs = [
-    glib
-  ] ++ (with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-ugly
-    gst-plugins-bad
-  ]) ++ lib.optionals stdenv.isDarwin [ CoreServices IOKit Security ];
-
-  cargoBuildFlags = [ "--no-default-features" "--features=img,video" ];
-
-  postInstall = ''
-    wrapProgram $out/bin/hunter --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
-  '';
-
-  cargoSha256 = "sha256-Bd/gilebxC4H+/1A41OSSfWBlHcSczsFcU2b+USnI74=";
-
-  meta = with lib; {
-    description = "The fastest file manager in the galaxy!";
-    homepage = "https://github.com/rabite0/hunter";
-    license = licenses.wtfpl;
-    maintainers = with maintainers; [ fufexan ];
-    # error[E0308]: mismatched types
-    # --> src/files.rs:502:62
-    # expected raw pointer `*const u8`, found raw pointer `*const i8`
-    broken = stdenv.isAarch64;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9865a76b7b12..2be930f79753 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16795,10 +16795,6 @@ with pkgs;
 
   hunspellWithDicts = dicts: callPackage ../development/libraries/hunspell/wrapper.nix { inherit dicts; };
 
-  hunter = callPackage ../applications/misc/hunter {
-    inherit (darwin.apple_sdk.frameworks) CoreServices IOKit Security;
-  };
-
   hwloc = callPackage ../development/libraries/hwloc {};
 
   inherit (callPackage ../development/tools/misc/hydra { })
