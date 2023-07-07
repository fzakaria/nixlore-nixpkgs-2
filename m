From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-companion: init at 2023.4,2023.460
Date: Fri, 07 Jul 2023 11:55:59 +0000
Message-ID: <242047.patch.d7982f96785d@nixpkgs.nixlore.dev>
In-Reply-To: <242047@nixpkgs.nixlore.dev>
References: <242047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242047/commits/d7982f96785dd927648b44b468e148673bf08c26
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/companion.nix | 35 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/companion.nix

diff --git a/pkgs/servers/home-assistant/companion.nix b/pkgs/servers/home-assistant/companion.nix
new file mode 100644
index 000000000000..6094ba74cdf8
--- /dev/null
+++ b/pkgs/servers/home-assistant/companion.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, unzip
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "home-assistant-companion";
+  version = "2023.4-2023.460";
+
+  src = fetchurl {
+    url = "https://github.com/home-assistant/iOS/releases/download/release%2F${lib.replaceStrings ["-"] ["%2F"] finalAttrs.version}/home-assistant-mac.zip";
+    sha256 = "1byxpjg9b06anl1wv8kl4rdnzzzhiisfcv1fpm54r70wwlls194n";
+  };
+  dontUnpack = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    unzip -d $out/Applications $src
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Companion app for Home Assistant";
+    homepage = "https://companion.home-assistant.io";
+    license = licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ emilytrau Enzime ];
+    platforms = platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6fac932b641..35a2dc0e3891 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25940,6 +25940,8 @@ with pkgs;
 
   home-assistant-cli = callPackage ../servers/home-assistant/cli.nix { };
 
+  home-assistant-companion = callPackage ../servers/home-assistant/companion.nix { };
+
   home-assistant-component-tests = recurseIntoAttrs home-assistant.tests.components;
 
   honk = callPackage ../servers/honk { };
