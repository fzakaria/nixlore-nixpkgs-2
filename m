From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: (cross) move bison and gperf to nativeBuildInputs
Date: Sun, 23 Apr 2023 01:48:58 +0000
Message-ID: <227722.patch.790628ae9f6b@nixpkgs.nixlore.dev>
In-Reply-To: <227722@nixpkgs.nixlore.dev>
References: <227722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227722/commits/790628ae9f6bc4a8f5f7a2c6945b68f8e3139345
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are tools which are executed at build time, so they need to be
in `nativeBuildInputs` rather than `buildInputs`.
---
 pkgs/applications/networking/browsers/chromium/common.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index e6dcf83e3f3e..fd4c7a9d1ab2 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -129,6 +129,7 @@ let
       python3WithPackages perl
       which
       llvmPackages.bintools
+      bison gperf
     ];
 
     buildInputs = [
@@ -142,7 +143,7 @@ let
       nasm
       nspr nss
       util-linux alsa-lib
-      bison gperf libkrb5
+      libkrb5
       glib gtk3 dbus-glib
       libXScrnSaver libXcursor libXtst libxshmfence libGLU libGL
       mesa # required for libgbm
