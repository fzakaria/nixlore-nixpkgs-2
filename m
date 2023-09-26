From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildGraalvmNativeImage: build with "-march=compatibility" by default
Date: Tue, 26 Sep 2023 16:51:52 +0000
Message-ID: <257473.patch.7db47744f53d@nixpkgs.nixlore.dev>
In-Reply-To: <257473@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473/commits/7db47744f53d37da0c03bd6059d3204d6213a454
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary for compatibility with all targets supported by nixpkgs.
---
 pkgs/build-support/build-graalvm-native-image/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/build-graalvm-native-image/default.nix b/pkgs/build-support/build-graalvm-native-image/default.nix
index 7212ffa40dcb..e25a71405089 100644
--- a/pkgs/build-support/build-graalvm-native-image/default.nix
+++ b/pkgs/build-support/build-graalvm-native-image/default.nix
@@ -13,6 +13,7 @@
 , nativeImageBuildArgs ? [
     (lib.optionalString stdenv.isDarwin "-H:-CheckToolchain")
     "-H:Name=${executable}"
+    "-march=compatibility"
     "--verbose"
   ]
   # Extra arguments to be passed to the native-image
