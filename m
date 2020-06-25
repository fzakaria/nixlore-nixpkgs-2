From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] retroarch: use prefixed pkg-config
Date: Thu, 25 Jun 2020 01:28:16 +0000
Message-ID: <91457.patch.96f72f94adb2@nixpkgs.nixlore.dev>
In-Reply-To: <91457@nixpkgs.nixlore.dev>
References: <91457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91457/commits/96f72f94adb24b7fdb65c9666fb00c415c21205d
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

retroarch knows how to use the correct pkg-config, so this is no
longer needed.
---
 pkgs/misc/emulators/retroarch/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/misc/emulators/retroarch/default.nix b/pkgs/misc/emulators/retroarch/default.nix
index a9950a14b4d9..bfc2c338769c 100644
--- a/pkgs/misc/emulators/retroarch/default.nix
+++ b/pkgs/misc/emulators/retroarch/default.nix
@@ -43,9 +43,6 @@ stdenv.mkDerivation rec {
                                               libXdmcp libXext libXxf86vm mesa udev
                                               wayland libxkbcommon ];
 
-  # we use prefix-less pkg-config
-  PKG_CONF_PATH = "pkg-config";
-
   enableParallelBuilding = true;
 
   configureFlags = stdenv.lib.optionals stdenv.isLinux [ "--enable-kms" "--enable-egl" ];
