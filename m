From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] v2ray: 4.45.0 -> 5.1.0
Date: Wed, 21 Sep 2022 06:45:58 +0000
Message-ID: <192194.patch.aa2dbce52e36@nixpkgs.nixlore.dev>
In-Reply-To: <192194@nixpkgs.nixlore.dev>
References: <192194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192194/commits/aa2dbce52e36242fb8f1b76125a7733eabf8b360
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/v2ray/core.nix    | 28 ++++++++++
 pkgs/tools/networking/v2ray/default.nix | 74 ++++++-------------------
 pkgs/tools/networking/v2ray/update.sh   |  3 +-
 3 files changed, 47 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/tools/networking/v2ray/core.nix

diff --git a/pkgs/tools/networking/v2ray/core.nix b/pkgs/tools/networking/v2ray/core.nix
new file mode 100644
index 000000000000..ff4beffa67d4
--- /dev/null
+++ b/pkgs/tools/networking/v2ray/core.nix
@@ -0,0 +1,28 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "v2ray-core";
+  version = "5.1.0";
+
+  src = fetchFromGitHub {
+    owner = "v2fly";
+    repo = "v2ray-core";
+    rev = "v${version}";
+    sha256 = "1w5mp6qi5i59w8ipg7nm6rivdbk8630fhgllkpiadsjdlb4nvc7k";
+  };
+
+  vendorSha256 = "1xl3wg7m7rpydi5j9cpwyha7h761nv3za6jcgnwhgazk0h1c5q26";
+
+  subPackages = [ "main" ];
+
+  postInstall = ''
+    mv $out/bin/{main,v2ray}
+  '';
+
+  meta = {
+    homepage = "https://www.v2fly.org/en_US/";
+    description = "A platform for building proxies to bypass network restrictions";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ servalcatty nickcao ];
+  };
+}
diff --git a/pkgs/tools/networking/v2ray/default.nix b/pkgs/tools/networking/v2ray/default.nix
index 630ea8ada8e6..820c4fd2b660 100644
--- a/pkgs/tools/networking/v2ray/default.nix
+++ b/pkgs/tools/networking/v2ray/default.nix
@@ -1,69 +1,31 @@
-{ lib, fetchFromGitHub, fetchurl, symlinkJoin, buildGoModule, runCommand, makeWrapper, nixosTests
-, v2ray-geoip, v2ray-domain-list-community, assets ? [ v2ray-geoip v2ray-domain-list-community ]
+{ lib
+, callPackage
+, symlinkJoin
+, runCommand
+, makeWrapper
+, nixosTests
+, v2ray-geoip
+, v2ray-domain-list-community
+, assets ? [ v2ray-geoip v2ray-domain-list-community ]
 }:
 
 let
-  version = "4.45.0";
-
-  src = fetchFromGitHub {
-    owner = "v2fly";
-    repo = "v2ray-core";
-    rev = "v${version}";
-    sha256 = "sha256-vVCWCppGeAc7dwY0fX+G0CU3Vy6OBPpDBUOBK3ykg60=";
-  };
-
-  vendorSha256 = "sha256-TbWMbIT578I8xbNsKgBeSP4MewuEKpfh62ZbJIeHgDs=";
-
-  assetsDrv = symlinkJoin {
+  core = callPackage ./core.nix { };
+  asset = symlinkJoin {
     name = "v2ray-assets";
     paths = assets;
   };
-
-  core = buildGoModule rec {
-    pname = "v2ray-core";
-    inherit version src;
-
-    inherit vendorSha256;
-
-    doCheck = false;
-
-    buildPhase = ''
-      buildFlagsArray=(-v -p $NIX_BUILD_CORES -ldflags="-s -w")
-      runHook preBuild
-      go build "''${buildFlagsArray[@]}" -o v2ray ./main
-      go build "''${buildFlagsArray[@]}" -o v2ctl -tags confonly ./infra/control/main
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      install -Dm755 v2ray v2ctl -t $out/bin
-    '';
-
-    meta = {
-      homepage = "https://www.v2fly.org/en_US/";
-      description = "A platform for building proxies to bypass network restrictions";
-      license = with lib.licenses; [ mit ];
-      maintainers = with lib.maintainers; [ servalcatty ];
-    };
-  };
-
-in runCommand "v2ray-${version}" {
-  inherit src version;
-  inherit (core) meta;
-
+in
+runCommand "v2ray-${core.version}"
+{
+  inherit (core) src version meta;
   nativeBuildInputs = [ makeWrapper ];
-
   passthru = {
     inherit core;
     updateScript = ./update.sh;
-    tests = {
-      simple-vmess-proxy-test = nixosTests.v2ray;
-    };
+    tests.simple = nixosTests.v2ray;
   };
-
 } ''
-  for file in ${core}/bin/*; do
-    makeWrapper "$file" "$out/bin/$(basename "$file")" \
-      --set-default V2RAY_LOCATION_ASSET ${assetsDrv}/share/v2ray
-  done
+  makeWrapper "${core}/bin/v2ray" "$out/bin/v2ray" \
+    --suffix XDG_DATA_DIRS ${asset}/share
 ''
diff --git a/pkgs/tools/networking/v2ray/update.sh b/pkgs/tools/networking/v2ray/update.sh
index 9b8e4cef13a4..2efea243eb8b 100755
--- a/pkgs/tools/networking/v2ray/update.sh
+++ b/pkgs/tools/networking/v2ray/update.sh
@@ -3,8 +3,7 @@
 set -eo pipefail
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
-version_nix=./default.nix
-deps_nix=./deps.nix
+version_nix=./core.nix
 nixpkgs=../../../..
 
 old_core_rev=$(sed -En 's/.*\bversion = "(.*?)".*/\1/p' "$version_nix")
