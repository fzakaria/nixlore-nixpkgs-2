From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitty: Suppress deprecation warnings on darwin
Date: Thu, 04 Nov 2021 15:46:18 +0000
Message-ID: <144623.patch.e4d81fd50f75@nixpkgs.nixlore.dev>
In-Reply-To: <144623@nixpkgs.nixlore.dev>
References: <144623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144623/commits/e4d81fd50f757ae93da106bdab16107518ac50db
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required because nix is building apps with an old macOS
framework and building kitty on macOS >= 11 triggers some deprecation
warnings. Kitty is built with -Werror so these warnings break the
otherwise-working build.
---
 pkgs/applications/terminal-emulators/kitty/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
index 4cd8f72b790f..a0fad211beb0 100644
--- a/pkgs/applications/terminal-emulators/kitty/default.nix
+++ b/pkgs/applications/terminal-emulators/kitty/default.nix
@@ -65,6 +65,8 @@ buildPythonApplication rec {
     libicns  # For the png2icns tool.
   ];
 
+  CFLAGS = lib.optionalString stdenv.isDarwin "-Wno-deprecated";
+
   propagatedBuildInputs = lib.optional stdenv.isLinux libGL;
 
   outputs = [ "out" "terminfo" ];
