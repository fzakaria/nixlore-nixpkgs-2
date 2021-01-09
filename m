From: "Kira Bruneau" <kira.bruneau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] yabridge: 2.2.1 -> 3.0.0
Date: Sat, 09 Jan 2021 07:25:25 +0000
Message-ID: <108835.patch.26a970df503c@nixpkgs.nixlore.dev>
In-Reply-To: <108835@nixpkgs.nixlore.dev>
References: <108835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108835/commits/26a970df503cab8bd27dbdc06a89b167178ec4b4
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/yabridge/default.nix         | 26 ++++++++++++++-----
 pkgs/tools/audio/yabridge/include-mutex.patch | 12 ---------
 2 files changed, 20 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/tools/audio/yabridge/include-mutex.patch

diff --git a/pkgs/tools/audio/yabridge/default.nix b/pkgs/tools/audio/yabridge/default.nix
index 500117442fb0..56f6cddb61ed 100644
--- a/pkgs/tools/audio/yabridge/default.nix
+++ b/pkgs/tools/audio/yabridge/default.nix
@@ -42,16 +42,28 @@ let
       sha256 = "0fspinnpyk1c9ay0h3wl8d4bbm6aswlypnrw2c7pk2i4mh981b4b";
     };
   };
+
+  # Derived from vst3.wrap
+  vst3 = rec {
+    version = "e2fbb41f28a4b311f2fc7d28e9b4330eec1802b6";
+    src = fetchFromGitHub {
+      owner = "robbert-vdh";
+      repo = "vst3sdk";
+      rev = version;
+      fetchSubmodules = true;
+      sha256 = "1fqpylkbljifwdw2z75agc0yxnhmv4b09fxs3rvlw1qmm5mwx0p2";
+    };
+  };
 in stdenv.mkDerivation rec {
   pname = "yabridge";
-  version = "2.2.1";
+  version = "3.0.0";
 
   # NOTE: Also update yabridgectl's cargoSha256 when this is updated
   src = fetchFromGitHub {
     owner = "robbert-vdh";
     repo = pname;
     rev = version;
-    sha256 = "0fg3r12hk8xm4698pbw9rjzcgrmibc2l3651pj96w0dzn6kyxi2g";
+    sha256 = "0ha7jhnkd2i49q5rz2hp7sq6hv19bir99x51hs6nvvcf16hlf2bp";
   };
 
   # Unpack subproject sources
@@ -62,11 +74,12 @@ in stdenv.mkDerivation rec {
     cp -R --no-preserve=mode,ownership ${function2.src} function2-${function2.version}
     tar -xf function2-patch-${function2.version}.tar.xz
     cp -R --no-preserve=mode,ownership ${tomlplusplus.src} tomlplusplus
+    cp -R --no-preserve=mode,ownership ${vst3.src} vst3
   )'';
 
-  patches = [
-    ./include-mutex.patch
-  ];
+  postPatch = ''
+    patchShebangs .
+  '';
 
   nativeBuildInputs = [
     meson
@@ -100,7 +113,8 @@ in stdenv.mkDerivation rec {
     mkdir -p "$out/bin" "$out/lib"
     cp yabridge-group.exe{,.so} "$out/bin"
     cp yabridge-host.exe{,.so} "$out/bin"
-    cp libyabridge.so "$out/lib"
+    cp libyabridge-vst2.so "$out/lib"
+    cp libyabridge-vst3.so "$out/lib"
   '';
 
   meta = with lib; {
diff --git a/pkgs/tools/audio/yabridge/include-mutex.patch b/pkgs/tools/audio/yabridge/include-mutex.patch
deleted file mode 100644
index 300e949b20d6..000000000000
--- a/pkgs/tools/audio/yabridge/include-mutex.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/common/communication.h b/src/common/communication.h
-index 968ac1e..f3a8453 100644
---- a/src/common/communication.h
-+++ b/src/common/communication.h
-@@ -17,6 +17,7 @@
- #pragma once
- 
- #include <atomic>
-+#include <mutex>
- 
- #include <bitsery/adapter/buffer.h>
- #include <bitsery/bitsery.h>
