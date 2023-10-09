From: "Ctem" <ctem@onebigeyeball.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ardour: make build optimization optional
Date: Mon, 09 Oct 2023 11:55:18 +0000
Message-ID: <259979.patch.c3fc9b101dbd@nixpkgs.nixlore.dev>
In-Reply-To: <259979@nixpkgs.nixlore.dev>
References: <259979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259979/commits/c3fc9b101dbd2fe221865e3f4c5adf15a5d24c89
X-GitHub-Login: ctem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unoptimized builds enable debug logging to stdout. This is particularly
useful for Lua DSP script development.
---
 pkgs/applications/audio/ardour/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
index 9a97b8d3c1be..a0ca97a580ff 100644
--- a/pkgs/applications/audio/ardour/default.nix
+++ b/pkgs/applications/audio/ardour/default.nix
@@ -54,6 +54,7 @@
 , vamp-plugin-sdk
 , wafHook
 , xjadeo
+, optimize ? true # disable to print Lua DSP script output to stdout
 , videoSupport ? true
 }:
 stdenv.mkDerivation rec {
@@ -155,11 +156,10 @@ stdenv.mkDerivation rec {
     "--docs"
     "--freedesktop"
     "--no-phone-home"
-    "--optimize"
     "--ptformat"
     "--run-tests"
     "--test"
-  ];
+  ] ++ lib.optional optimize "--optimize";
   # removed because it fixes https://tracker.ardour.org/view.php?id=8161 and https://tracker.ardour.org/view.php?id=8437
   # "--use-external-libs"
 
