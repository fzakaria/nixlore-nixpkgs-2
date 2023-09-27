From: "MadMcCrow" <noe.perard+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hashlink: Add haxelib library to output
Date: Wed, 27 Sep 2023 10:21:32 +0000
Message-ID: <257628.patch.e7b81e2a1105@nixpkgs.nixlore.dev>
In-Reply-To: <257628@nixpkgs.nixlore.dev>
References: <257628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257628/commits/e7b81e2a1105c6a93abd9ab9c2c04f0b4094968b
X-GitHub-Login: MadMcCrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hashlink library is necessary to use the HL/C pipeline, allowing native compilation (in C with GCC) of haxe code.
The library is then detected by haxe, if in lib/haxe/{name}/{versionWithCommas}/...

Another way would be to do a separate package in haxePackages. but since it uses the same source I don't know if it's sane to not re-use.
---
 pkgs/development/interpreters/hashlink/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/interpreters/hashlink/default.nix b/pkgs/development/interpreters/hashlink/default.nix
index dc5f153c5ee1..0b2fa39c96af 100644
--- a/pkgs/development/interpreters/hashlink/default.nix
+++ b/pkgs/development/interpreters/hashlink/default.nix
@@ -44,6 +44,17 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ getconf ];
 
+  # append default installPhase with library install for haxe
+  postInstall = let
+    haxelibPath =
+      "$out/lib/haxe/hashlink/${lib.replaceStrings [ "." ] [ "," ] version}";
+  in ''
+    mkdir -p "${haxelibPath}"
+    echo -n "${version}" > "${haxelibPath}/../.current"
+    cp -r other/haxelib/* "${haxelibPath}"
+  '';
+
+
   postFixup = lib.optionalString stdenv.isDarwin ''
     install_name_tool -change libhl.dylib $out/lib/libhl.dylib $out/bin/hl
   '';
