From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] firefox: enable pgo on musl
Date: Mon, 31 Oct 2022 10:18:22 +0000
Message-ID: <198773.patch.8518e004c107@nixpkgs.nixlore.dev>
In-Reply-To: <198773@nixpkgs.nixlore.dev>
References: <198773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198773/commits/8518e004c107f853863923088223d61917fd2143
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/common.nix         | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 510893c9141a..d8a14c2d67ac 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -91,7 +91,7 @@
 , jackSupport ? stdenv.isLinux, libjack2
 , jemallocSupport ? !stdenv.hostPlatform.isMusl, jemalloc
 , ltoSupport ? (stdenv.isLinux && stdenv.is64bit && !stdenv.hostPlatform.isRiscV), overrideCC, buildPackages
-, pgoSupport ? (stdenv.isLinux && stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.hostPlatform.isMusl), xvfb-run
+, pgoSupport ? (stdenv.isLinux && stdenv.hostPlatform == stdenv.buildPlatform), xvfb-run
 , pipewireSupport ? waylandSupport && webrtcSupport
 , pulseaudioSupport ? stdenv.isLinux, libpulseaudio
 , sndioSupport ? stdenv.isLinux, sndio
@@ -320,11 +320,23 @@ buildStdenv.mkDerivation ({
        "--with-pgo-profile-path="$TMPDIR/merged.profdata""
        "--with-pgo-jarlog="$TMPDIR/jarlog""
      )
+     ${lib.optionalString stdenv.hostPlatform.isMusl ''
+       LDFLAGS="$OLD_LDFLAGS"
+       unset OLD_LDFLAGS
+     ''}
    else
      echo "Configuring to generate profiling data"
      configureFlagsArray+=(
        "--enable-profile-generate=cross"
      )
+     ${lib.optionalString stdenv.hostPlatform.isMusl
+     # Set the rpath appropriately for the profiling run
+     # During the profiling run, loading libraries from $out would fail,
+     # since the profiling build has not been installed to $out
+     ''
+       OLD_LDFLAGS="$LDFLAGS"
+       LDFLAGS="-Wl,-rpath,$(pwd)/mozobj/dist/${binaryName}"
+     ''}
    fi
   '' + lib.optionalString googleAPISupport ''
     # Google API key used by Chromium and Firefox.
