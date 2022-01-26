From: "ChaotiCryptidz" <chaoticryptidz@owo.monster>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] roc-toolkit: add sox support
Date: Wed, 26 Jan 2022 19:27:04 +0000
Message-ID: <156892.patch.c0fd51a23c7d@nixpkgs.nixlore.dev>
In-Reply-To: <156892@nixpkgs.nixlore.dev>
References: <156892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156892/commits/c0fd51a23c7dcfa89fd14d46f9b9d8994095e5db
X-GitHub-Login: chaoticryptidz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sox is required for using roc-send with any input source other than PulseAudio.
---
 pkgs/development/libraries/audio/roc-toolkit/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/audio/roc-toolkit/default.nix b/pkgs/development/libraries/audio/roc-toolkit/default.nix
index a155ba0d3e23..59a0e9eac80e 100644
--- a/pkgs/development/libraries/audio/roc-toolkit/default.nix
+++ b/pkgs/development/libraries/audio/roc-toolkit/default.nix
@@ -11,7 +11,9 @@
   libunwindSupport ? true,
   libunwind,
   pulseaudioSupport ? true,
-  libpulseaudio
+  libpulseaudio,
+  soxSupport ? true,
+  sox
 }:
 
 stdenv.mkDerivation rec {
@@ -36,15 +38,16 @@ stdenv.mkDerivation rec {
     libuv
   ] ++ lib.optional openfecSupport openfec
     ++ lib.optional libunwindSupport libunwind
-    ++ lib.optional pulseaudioSupport libpulseaudio;
+    ++ lib.optional pulseaudioSupport libpulseaudio
+    ++ lib.optional soxSupport sox;
 
   sconsFlags =
     [ "--build=${stdenv.buildPlatform.config}"
       "--host=${stdenv.hostPlatform.config}"
       "--prefix=${placeholder "out"}"
-      "--disable-sox"
       "--disable-doc"
       "--disable-tests" ] ++
+    lib.optional (!soxSupport) "--disable-sox" ++
     lib.optional (!libunwindSupport) "--disable-libunwind" ++
     lib.optional (!pulseaudioSupport) "--disable-pulseaudio" ++
     (if (!openfecSupport)
