From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-unwrapped: add nss to LD_LIBRARY_PATH
Date: Tue, 19 Jul 2022 09:08:40 +0000
Message-ID: <182069.patch.adfa098f0c37@nixpkgs.nixlore.dev>
In-Reply-To: <182069@nixpkgs.nixlore.dev>
References: <182069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182069/commits/adfa098f0c37a236ba490594ebbfbf2dec6c2e56
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/pull/119434#issuecomment-1188433605
---
 .../networking/browsers/firefox/common.nix          | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 9e3a08cb6668..0f35ce27ffc4 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -143,6 +143,8 @@ assert pipewireSupport -> !waylandSupport || !webrtcSupport -> throw "${pname}:
 let
   flag = tf: x: [(if tf then "--enable-${x}" else "--disable-${x}")];
 
+  nssPackage = if lib.versionAtLeast version "92" then nss_latest else nss_esr;
+
   # Target the LLVM version that rustc is built with for LTO.
   llvmPackages0 = rustc.llvmPackages;
   llvmPackagesBuildBuild0 = pkgsBuildBuild.rustc.llvmPackages;
@@ -434,7 +436,7 @@ buildStdenv.mkDerivation ({
     zip
     zlib
   ]
-  ++ [ (if (lib.versionAtLeast version "92") then nss_latest else nss_esr) ]
+  ++ [ nssPackage ]
   ++ lib.optional  alsaSupport alsa-lib
   ++ lib.optional  jackSupport libjack2
   ++ lib.optional  pulseaudioSupport libpulseaudio # only headers are needed
@@ -499,9 +501,14 @@ buildStdenv.mkDerivation ({
     # Remove SDK cruft. FIXME: move to a separate output?
     rm -rf $out/share/idl $out/include $out/lib/${binaryName}-devel-*
 
-    # Needed to find Mozilla runtime
-    gappsWrapperArgs+=(--argv0 "$out/bin/.${binaryName}-wrapped")
+    gappsWrapperArgs+=(
+      # Needed to find Mozilla runtime
+      --argv0 "$out/bin/.${binaryName}-wrapped"
+
+      --prefix LD_LIBRARY_PATH ':' "$libs"
+    )
   '';
+  libs = lib.makeLibraryPath [ nssPackage ];
 
   # Workaround: The separateDebugInfo hook skips artifacts whose build ID's length is not 40.
   # But we got 16-length build ID here. The function body is mainly copied from pkgs/build-support/setup-hooks/separate-debug-info.sh
