From: =?utf-8?q?Jakub_Soko=C5=82owski?= <jakub@status.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nimbus: init at 22.11.0
Date: Tue, 27 Sep 2022 17:35:57 +0000
Message-ID: <193216.patch.7f114675cc89@nixpkgs.nixlore.dev>
In-Reply-To: <193216@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216/commits/7f114675cc89f97f2187363fe01e5646f060ad9b
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nimbus is a client for the Ethereum consensus layer (eth2) and
execution layer (eth1) that is lightweight, secure and easy to use.

Signed-off-by: Jakub Sokołowski <jakub@status.im>
---
 .../blockchains/nimbus/default.nix            | 75 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 10 +++
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/applications/blockchains/nimbus/default.nix

diff --git a/pkgs/applications/blockchains/nimbus/default.nix b/pkgs/applications/blockchains/nimbus/default.nix
new file mode 100644
index 000000000000..e4101312b386
--- /dev/null
+++ b/pkgs/applications/blockchains/nimbus/default.nix
@@ -0,0 +1,75 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+, nim
+, which
+, writeScriptBin
+  # Options: nimbus_light_client, nimbus_validator_client, nimbus_signing_node
+, makeTargets ? [ "nimbus_beacon_node" ]
+  # These are the only platforms tested in CI and considered stable.
+, stablePlatforms ? [
+  "x86_64-linux" "aarch64-linux" "armv7a-linux"
+  "x86_64-darwin" "aarch64-darwin"
+  "x86_64-windows"
+]
+}:
+
+# Version 1.6.10 is known to be stable and overriden in top-level.
+assert nim.version == "1.6.10";
+
+stdenv.mkDerivation rec {
+  pname = "nimbus";
+  version = "23.2.0";
+  commit = "6b9381ef";
+  name = "${pname}-${version}-${commit}";
+
+  src = fetchFromGitHub {
+    owner = "status-im";
+    repo = "nimbus-eth2";
+    rev = "v${version}";
+    sha256 = "sha256-+QIimBo2a/4OPTZMvVPm/+f8c8QNfXo+oNKGpJKh0bI=";
+    fetchSubmodules = true;
+  };
+
+  # Fix for Nim compiler calling 'git rev-parse' and 'lsb_release'.
+  nativeBuildInputs = let
+    fakeGit = writeScriptBin "git" "echo $commit";
+    fakeLsbRelease = writeScriptBin "lsb_release" "echo nix";
+  in [ fakeGit fakeLsbRelease nim which ];
+
+  enableParallelBuilding = true;
+
+  # Disable CPU optmizations that make binary not portable.
+  NIMFLAGS = "-d:disableMarchNative";
+
+  makeFlags = makeTargets ++ [ "USE_SYSTEM_NIM=1" ];
+
+  # Generate the nimbus-build-system.paths file.
+  configurePhase = ''
+    patchShebangs scripts vendor/nimbus-build-system/scripts
+    make nimbus-build-system-paths
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    rm build/generate_makefile
+    cp build/* $out/bin
+  '';
+
+  meta = with lib; {
+    homepage = "https://nimbus.guide/";
+    downloadPage = "https://github.com/status-im/nimbus-eth2/releases";
+    changelog = "https://github.com/status-im/nimbus-eth2/blob/stable/CHANGELOG.md";
+    description = "Nimbus is a lightweight client for the Ethereum consensus layer";
+    longDescription = ''
+      Nimbus is an extremely efficient consensus layer client implementation.
+      While it's optimised for embedded systems and resource-restricted devices --
+      including Raspberry Pis, its low resource usage also makes it an excellent choice
+      for any server or desktop (where it simply takes up fewer resources).
+    '';
+    branch = "stable";
+    license = with licenses; [ asl20 mit ];
+    maintainers = with maintainers; [ jakubgs ];
+    platforms = stablePlatforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d24ae3dfb64..0e281ee49579 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34896,6 +34896,16 @@ with pkgs;
 
   nbxplorer = callPackage ../applications/blockchains/nbxplorer { };
 
+  nimbus = callPackage ../applications/blockchains/nimbus {
+    nim = nim.overrideAttrs (_: rec {
+      version = "1.6.10";
+      src = fetchurl {
+        url = "https://nim-lang.org/download/nim-${version}.tar.xz";
+        hash = "sha256-E9dwL4tXCHur6M0FHBO8VqMXFBi6hntJxrvQmynST+o=";
+      };
+    });
+  };
+
   pivx = libsForQt5.callPackage ../applications/blockchains/pivx { withGui = true; };
   pivxd = callPackage ../applications/blockchains/pivx {
     withGui = false;
