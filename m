From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-premium: init at 2022.11.25
Date: Wed, 11 Jan 2023 12:20:21 +0000
Message-ID: <210195.patch.d477e6cc2482@nixpkgs.nixlore.dev>
In-Reply-To: <210195@nixpkgs.nixlore.dev>
References: <210195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210195/commits/d477e6cc24828015a6749501e8e2e9f4672f727d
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
index 000000000000..997b179b832e
--- /dev/null
+++ b/pkgs/tools/networking/clash-premium/default.nix
@@ -0,0 +1,71 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, gzip
+, writeShellScript
+, curl
+, jq
+, common-updater-scripts
+, coreutils
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "clash-premium";
+  version = "2022.11.25";
+
+  src = passthru.sources.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+
+  unpackPhase = ''
+    ${gzip}/bin/gzip -dc $src > clash
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm 755 clash $out/bin/clash-premium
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
index 5971d6bbb3ae..57d64fd7266e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3873,6 +3873,8 @@ with pkgs;
 
   clash-geoip = callPackage ../data/misc/clash-geoip { };
 
+  clash-premium = callPackage ../tools/networking/clash-premium { };
+
   clevercsv = with python3Packages; toPythonApplication clevercsv;
 
   clevis = callPackage ../tools/security/clevis {
