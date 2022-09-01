From: "nanashi0x74" <rian.lindenberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] flutter: fix buildPhase after .packages deprecation
Date: Thu, 01 Sep 2022 19:33:20 +0000
Message-ID: <189338.patch.ffb72bdc5bb3@nixpkgs.nixlore.dev>
In-Reply-To: <189338@nixpkgs.nixlore.dev>
References: <189338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189338/commits/ffb72bdc5bb3a9343723f35923a3186be6bf4899
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://medium.com/dartlang/dart-2-18-f4b3101f146c#514e
---
 pkgs/development/compilers/flutter/flutter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index 28a78c3e3060..f2c861356ab6 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -65,7 +65,7 @@ let
       popd
 
       local revision="$(cd "$FLUTTER_ROOT"; git rev-parse HEAD)"
-      ${dart}/bin/dart --snapshot="$SNAPSHOT_PATH" --packages="$FLUTTER_TOOLS_DIR/.packages" "$SCRIPT_PATH"
+      ${dart}/bin/dart --snapshot="$SNAPSHOT_PATH" --packages="$FLUTTER_TOOLS_DIR/.dart_tool/package_config.json" "$SCRIPT_PATH"
       echo "$revision" > "$STAMP_PATH"
       echo -n "${version}" > version
 
