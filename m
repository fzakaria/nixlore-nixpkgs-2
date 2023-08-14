From: "Ctem" <ctem@onebigeyeball.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] ardour: make build optimization optional
Date: Mon, 14 Aug 2023 16:38:35 +0000
Message-ID: <249156.patch.6d3ab5f8aa22@nixpkgs.nixlore.dev>
In-Reply-To: <249156@nixpkgs.nixlore.dev>
References: <249156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249156/commits/6d3ab5f8aa224e5aef86152c3945566aefcefad9
X-GitHub-Login: TheBrainScrambler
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
 
