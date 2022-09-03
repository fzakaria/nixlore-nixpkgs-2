From: "Nash Pillai" <nash.pillai@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] qtile: build ffi modules (fixes #165079)
Date: Sat, 03 Sep 2022 06:21:01 +0000
Message-ID: <189551.patch.864b961a5cfc@nixpkgs.nixlore.dev>
In-Reply-To: <189551@nixpkgs.nixlore.dev>
References: <189551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189551/commits/864b961a5cfc66aa7d9857448c19f7d6f797d86e
X-GitHub-Login: nash-pillai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PulseVolume widget doesn't work without this
---
 pkgs/applications/window-managers/qtile/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
index 93636ae36b01..ba4c71be74f9 100644
--- a/pkgs/applications/window-managers/qtile/default.nix
+++ b/pkgs/applications/window-managers/qtile/default.nix
@@ -11,6 +11,7 @@
 , wayland
 , wlroots
 , xcbutilcursor
+, pulseaudio
 }:
 
 let
@@ -37,6 +38,10 @@ let
       substituteInPlace libqtile/backend/x11/xcursors.py \
         --replace libxcb-cursor.so.0 ${xcbutilcursor.out}/lib/libxcb-cursor.so.0
     '';
+    
+    preBuild = ''
+      ./scripts/ffibuild
+    '';
 
     SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
@@ -67,6 +72,7 @@ let
       wayland
       wlroots
       libxkbcommon
+      pulseaudio
     ];
 
     # for `qtile check`, needs `stubtest` and `mypy` commands
