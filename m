From: "mib" <mib@mib.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zephyr-sdk: init at 0.16.1
Date: Wed, 13 Sep 2023 20:33:25 +0000
Message-ID: <255017.patch.1ea3dbed8215@nixpkgs.nixlore.dev>
In-Reply-To: <255017@nixpkgs.nixlore.dev>
References: <255017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255017/commits/1ea3dbed82154972b2c9c8eb08113ed5abe26675
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Artemis Tosini <me@artem.ist>
Co-authored-by: Robert Schütz <rschuetz17@gmail.com>
Co-authored-by: rndmono
---
 pkgs/by-name/ze/zephyr-sdk/package.nix | 51 ++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ze/zephyr-sdk/package.nix

diff --git a/pkgs/by-name/ze/zephyr-sdk/package.nix b/pkgs/by-name/ze/zephyr-sdk/package.nix
new file mode 100644
index 000000000000..4671c2479147
--- /dev/null
+++ b/pkgs/by-name/ze/zephyr-sdk/package.nix
@@ -0,0 +1,51 @@
+{ lib
+, stdenv
+, fetchurl
+, python38
+, autoPatchelfHook
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zephyr-sdk";
+  version = "0.16.1";
+
+  src = let
+    inherit (finalAttrs) version;
+  in builtins.getAttr stdenv.hostPlatform.system {
+    "x86_64-linux" = fetchurl {
+      url = "https://github.com/zephyrproject-rtos/sdk-ng/releases/download/v${version}/zephyr-sdk-${version}_linux-x86_64.tar.xz";
+      hash = "sha256-UTONUapM6iUWZBzg2dwLUbdjd58A3EVkorwN1xPfIsc=";
+    };
+    "aarch64-linux" = fetchurl {
+      url = "https://github.com/zephyrproject-rtos/sdk-ng/releases/download/v${version}/zephyr-sdk-${version}_linux-aarch64.tar.xz";
+      hash = "sha256-BiuytcR8pW3Sm3+S3X8Hpc4iulE3WdK2lgvGWFMesAw=";
+    };
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    stdenv.cc.cc
+    python38
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    cp -r . $out
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/zephyrproject-rtos/sdk-ng";
+    description = "Collection of compilers and tools for the Zephyr RTOS";
+    license = licenses.asl20;
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    maintainers = with maintainers; [ mib ];
+    sourceProvenance = with sourceTypes; [
+      binaryFirmware
+      binaryNativeCode
+    ];
+  };
+})
