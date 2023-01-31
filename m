From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoom-us: add required x libraries
Date: Tue, 31 Jan 2023 16:26:17 +0000
Message-ID: <213804.patch.2c3882399f7f@nixpkgs.nixlore.dev>
In-Reply-To: <213804@nixpkgs.nixlore.dev>
References: <213804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213804/commits/2c3882399f7f57fff1d2ea78c1b5bc9e25394a03
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zoom-us fails to start for me without these

(removing `~/.zoom` and setting `QT_DEBUG_PLUGINS=1` helped diagnose)
---
 .../networking/instant-messengers/zoom-us/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index af321660676b..995abab36b42 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -103,6 +103,8 @@ let
     xorg.libxshmfence
     xorg.xcbutilimage
     xorg.xcbutilkeysyms
+    xorg.xcbutilrenderutil
+    xorg.xcbutilwm
     xorg.libXfixes
     xorg.libXtst
     udev
