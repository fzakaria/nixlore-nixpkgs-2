From: "Pavel Sobolev" <paveloom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] whisparr: init at 2.0.0.548
Date: Tue, 18 Jul 2023 15:05:51 +0000
Message-ID: <244172.patch.db4f9004c8c4@nixpkgs.nixlore.dev>
In-Reply-To: <244172@nixpkgs.nixlore.dev>
References: <244172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244172/commits/db4f9004c8c40f79960c30b3afef2d7eb2f16586
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr/package.nix | 96 ++++++++++++++++++++++++++++
 pkgs/by-name/wh/whisparr/update.sh   | 55 ++++++++++++++++
 2 files changed, 151 insertions(+)
 create mode 100644 pkgs/by-name/wh/whisparr/package.nix
 create mode 100755 pkgs/by-name/wh/whisparr/update.sh

diff --git a/pkgs/by-name/wh/whisparr/package.nix b/pkgs/by-name/wh/whisparr/package.nix
new file mode 100644
index 000000000000..b2db8c9e0f45
--- /dev/null
+++ b/pkgs/by-name/wh/whisparr/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+
+  curl,
+  dotnet-runtime,
+  fetchurl,
+  icu,
+  libmediainfo,
+  makeWrapper,
+  mono,
+  openssl,
+  sqlite,
+  zlib,
+
+  nixosTests,
+}:
+
+let
+  os = if stdenv.hostPlatform.isDarwin then "osx" else "linux";
+  system = stdenv.hostPlatform.system;
+  arch =
+    {
+      aarch64-darwin = "arm64";
+      aarch64-linux = "arm64";
+      x86_64-darwin = "x64";
+      x86_64-linux = "x64";
+    }
+    ."${system}" or (throw "Unsupported system: ${system}");
+  hash =
+    {
+      arm64-linux-hash = "sha256-s0j3ZYqS0fp8yLxPXP25BvLzLt7Uisl2c+94saMWEMw=";
+      arm64-osx-hash = "sha256-vHUtrMHJ1g7ltGuf765/IVDAWfanSUGRQbVnzsuTgrQ=";
+      x64-linux-hash = "sha256-mYLDQxAS6WV8CWzG1gSjPl37SJaVoLV21Meh1cRk45w=";
+      x64-osx-hash = "sha256-YNUb5eOc0iMOjZ9vbYLodFp5jlqk1OcOyRi10REyVX4=";
+    }
+    ."${arch}-${os}-hash";
+in
+stdenv.mkDerivation rec {
+  pname = "whisparr";
+  version = "2.0.0.548";
+
+  src = fetchurl {
+    name = "${pname}-${arch}-${os}-${version}.tar.gz";
+    url = "https://whisparr.servarr.com/v1/update/nightly/updatefile?runtime=netcore&version=${version}&arch=${arch}&os=${os}";
+    inherit hash;
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  runtimeLibs = lib.makeLibraryPath [
+    curl
+    icu
+    libmediainfo
+    mono
+    openssl
+    sqlite
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    rm -rf "Whisparr.Update"
+
+    mkdir -p $out/{bin,share/${pname}-${version}}
+    cp -r * $out/share/${pname}-${version}/
+
+    makeWrapper "${dotnet-runtime}/bin/dotnet" $out/bin/Whisparr \
+      --add-flags "$out/share/${pname}-${version}/Whisparr.dll" \
+      --prefix LD_LIBRARY_PATH : ${runtimeLibs}
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+    tests.smoke-test = nixosTests.whisparr;
+  };
+
+  meta = {
+    description = "Adult movie collection manager for Usenet and BitTorrent users";
+    homepage = "https://wiki.servarr.com/en/whisparr";
+    changelog = "https://whisparr.servarr.com/v1/update/nightly/changes";
+    license = lib.licenses.gpl3Only;
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "Whisparr";
+    maintainers = [ lib.maintainers.paveloom ];
+  };
+}
diff --git a/pkgs/by-name/wh/whisparr/update.sh b/pkgs/by-name/wh/whisparr/update.sh
new file mode 100755
index 000000000000..6e9b69e65a02
--- /dev/null
+++ b/pkgs/by-name/wh/whisparr/update.sh
@@ -0,0 +1,55 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused jq nix-prefetch
+#shellcheck shell=bash
+
+set -e
+
+dirname="$(dirname "$0")"
+
+updateVersion() {
+  version=$1
+  echo "Updating the version..."
+  sed -i "s#version = \"[0-9.]*\"#version = \"$version\"#" "$dirname/package.nix"
+}
+
+updateHash()
+{
+  version=$1
+  arch=$2
+  os=$3
+
+  system="${arch}-${os}"
+  hashKey="${system}-hash"
+
+  echo "Updating the hash for the \`${system}\` system..."
+  url="https://whisparr.servarr.com/v1/update/nightly/updatefile?runtime=netcore&version=${version}&arch=${arch}&os=${os}"
+  hash=$(nix-prefetch-url --type sha256 --name "whisparr-$system-$version.tar.gz" "$url")
+  sriHash="$(nix hash to-sri --type sha256 "$hash")"
+
+  sed -i "s#$hashKey = \"[a-zA-Z0-9\/+-=]*\"#$hashKey = \"$sriHash\"#" "$dirname/package.nix"
+}
+
+echo "Checking for updates of Whisparr..."
+
+currentVersion=$(nix eval --raw -f "$dirname"/../../../.. whisparr.version)
+echo "Current version: \`$currentVersion\`."
+
+echo "Fetching the latest version..."
+latestVersion=$(
+  curl -s "https://whisparr.servarr.com/v1/update/nightly/changes?runtime=netcore&os=linux" |
+  jq -r .[0].version
+)
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+  echo "Whisparr is up-to-date."
+  exit 0
+else
+  echo "New version is available: \`$latestVersion\`."
+fi
+
+updateHash "$latestVersion" arm64 linux
+updateHash "$latestVersion" arm64 osx
+updateHash "$latestVersion" x64 linux
+updateHash "$latestVersion" x64 osx
+
+updateVersion "$latestVersion"
