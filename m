From: "jackkav" <jackkav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bump 0.1.8, cp server.js to drv
Date: Fri, 21 Jul 2023 00:02:35 +0000
Message-ID: <244595.patch.d09e35a83719@nixpkgs.nixlore.dev>
In-Reply-To: <244595@nixpkgs.nixlore.dev>
References: <244595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244595/commits/d09e35a8371957193b6e9dccd809e468a6ac9588
X-GitHub-Login: jackkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/stremio-service/default.nix         | 35 ++++++++++++++-----
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/video/stremio-service/default.nix b/pkgs/applications/video/stremio-service/default.nix
index 9fb0ffbfaa57..410bd28f12c3 100644
--- a/pkgs/applications/video/stremio-service/default.nix
+++ b/pkgs/applications/video/stremio-service/default.nix
@@ -1,17 +1,34 @@
-{ lib, fetchFromGitHub, rustPlatform, pkg-config, openssl, gtk3 }:
+{ lib, stdenv, fetchurl, fetchFromGitHub, rustPlatform, pkg-config, openssl, gtk3 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "stremio-service";
-  version = "6e987ff";
+  version = "0.1.8";
 
-  src = fetchFromGitHub {
-    owner = "Stremio";
-    repo = pname;
-    rev = "6e987ff193696cca4b0ce78b93e3ca43477a7c37";
-    sha256 = "sha256-G3FQhsKmyyOLsNLfzwkFB/xJTwPQGnzVC6KbrXCDtjw=";
+  src = stdenv.mkDerivation rec {
+    name = "${pname}-source-${version}";
+    src = fetchFromGitHub {
+      owner = "Stremio";
+      repo = pname;
+      rev = "v${version}";
+      sha256 = "sha256-PySvGT7Za5NeQgW1OwAo3ja9FnKrQ/ofh217RkWewW0=";
+    };
+    server-js = fetchurl {
+      url = "https://dl.strem.io/server/v4.20.2/desktop/server.js";
+      sha256 = "sha256-YtoQG8ppBVpe86DjyRKhDwmHhVRYpIOkEDuH21YseWA=";
+    };
+    installPhase = ''
+      mkdir -p $out
+      cp -R ./* $out/
+      ls -al $out/resources/bin/linux/
+      cp ${server-js} $out/resources/bin/linux/server.js
+      ls -al $out/resources/bin/linux/
+    '';
   };
-  cargoBuildFlags = "--features=offline-build";
-  cargoSha256 = "sha256-NX43rF71wq/mFJJrxImUfpbnqRA9/kGb12yAjhHseYo=";
+
+  cargoBuildFeatures = [ "offline-build" "bundled" ];
+  doCheck = false;
+  cargoCheckFeatures = [ "offline-build" "bundled" ];
+  cargoSha256 = "sha256-aHIkHw2KvveuURq5yvSLXACIinQF89ZtHuV5o2fJmks=";
   buildInputs = [ gtk3 openssl ];
   nativeBuildInputs = [ pkg-config ];
   meta = with lib; {
