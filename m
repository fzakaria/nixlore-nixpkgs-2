From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-premium: init at 2022.11.25
Date: Fri, 30 Dec 2022 11:22:52 +0000
Message-ID: <208345.patch.4a6a91c4080a@nixpkgs.nixlore.dev>
In-Reply-To: <208345@nixpkgs.nixlore.dev>
References: <208345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208345/commits/4a6a91c4080aa443e54cc4a04ec2be56510218eb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/clash-premium/default.nix      | 71 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/tools/networking/clash-premium/default.nix

diff --git a/pkgs/tools/networking/clash-premium/default.nix b/pkgs/tools/networking/clash-premium/default.nix
new file mode 100644
index 000000000000..0be64565d0e8
--- /dev/null
+++ b/pkgs/tools/networking/clash-premium/default.nix
@@ -0,0 +1,71 @@
+{ lib
+, stdenv
+, fetchurl
+, gzip
+, writeShellScript
+, curl
+, jq
+, common-updater-scripts
+, coreutils
+}:
+
+stdenv.mkDerivation rec {
+  pname = "clash-premium";
+  version = "2022.11.25";
+
+  src = passthru.sources.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  unpackPhase = ''
+    ${gzip}/bin/gzip -dc $src > clash
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm 755 clash $out/bin/clash
+    runHook postInstall
+  '';
+
+  passthru = {
+    sources = {
+      "aarch64-darwin" = fetchurl {
+        url = "https://github.com/Dreamacro/clash/releases/download/premium/clash-darwin-arm64-${version}.gz";
+        sha256 = "gQb6l4H8ZjroAC7TEAm2LTWsnCS7CEXmitVOgso55Qk=";
+      };
+      "aarch64-linux" = fetchurl {
+        url = "https://github.com/Dreamacro/clash/releases/download/premium/clash-linux-arm64-${version}.gz";
+        sha256 = "rLHyBKHiJ2sh3u1enMbCnuj9cvrblsG+6b+ItKaM8FU=";
+      };
+      "x86_64-darwin" = fetchurl {
+        url = "https://github.com/Dreamacro/clash/releases/download/premium/clash-darwin-amd64-${version}.gz";
+        sha256 = "aXs3/sJAfZDEpOnXY6RfMs6EHyNbUYOx7ZQJ4ONDMCM=";
+      };
+      "x86_64-linux" = fetchurl {
+        url = "https://github.com/Dreamacro/clash/releases/download/premium/clash-linux-amd64-${version}.gz";
+        sha256 = "1s4K+rjlwWqXrCE2L8QveFL8CTgvGMYzniuZMgY1+eE=";
+      };
+    };
+    updateScript = writeShellScript "update-clash-premium" ''
+      set -o errexit
+      export PATH="${lib.makeBinPath [ curl jq common-updater-scripts coreutils ]}"
+      TITLE=$(curl "https://api.github.com/repos/Dreamacro/clash/releases/26312156" | jq -r .name)
+      NEW_VERSION=$(echo $TITLE | cut -b 9-18)
+      if [[ "${version}" = "$NEW_VERSION" ]]; then
+          echo "The new version same as the old version."
+          exit 0
+      fi
+      for platform in ${lib.escapeShellArgs meta.platforms}; do
+        update-source-version "clash-premium" "0" "${lib.fakeSha256}" --source-key="sources.$platform"
+        update-source-version "clash-premium" "$NEW_VERSION" --source-key="sources.$platform"
+      done
+    '';
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/Dreamacro/clash/releases/tag/premium";
+    description = "Close-sourced pre-built Clash binary with TUN support";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ candyc1oud ];
+    platforms = builtins.attrNames passthru.sources;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ed086889bef..fc7b5e72c9e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3868,6 +3868,8 @@ with pkgs;
 
   clash-geoip = callPackage ../data/misc/clash-geoip { };
 
+  clash-premium = callPackage ../tools/networking/clash-premium { };
+
   clevercsv = with python3Packages; toPythonApplication clevercsv;
 
   clevis = callPackage ../tools/security/clevis {
