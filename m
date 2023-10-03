From: "Tom Wieczorek" <tom@bibbu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k0s: init at 1.30.4+k0s.0
Date: Tue, 03 Oct 2023 19:05:36 +0000
Message-ID: <258846.patch.a6ec51e4ffa6@nixpkgs.nixlore.dev>
In-Reply-To: <258846@nixpkgs.nixlore.dev>
References: <258846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258846/commits/a6ec51e4ffa69bc7af41a203e62b766abb1eff10
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Tom Wieczorek <tom@bibbu.net>
---
 .../networking/cluster/k0s/1_30.nix           | 17 ++++
 .../networking/cluster/k0s/default.nix        | 71 +++++++++++++++
 .../networking/cluster/k0s/update-script.bash | 90 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++
 4 files changed, 183 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/k0s/1_30.nix
 create mode 100644 pkgs/applications/networking/cluster/k0s/default.nix
 create mode 100755 pkgs/applications/networking/cluster/k0s/update-script.bash

diff --git a/pkgs/applications/networking/cluster/k0s/1_30.nix b/pkgs/applications/networking/cluster/k0s/1_30.nix
new file mode 100644
index 000000000000..68d2f6b741e8
--- /dev/null
+++ b/pkgs/applications/networking/cluster/k0s/1_30.nix
@@ -0,0 +1,17 @@
+{
+  version = "1.30.4+k0s.0";
+  srcs = {
+    armv7l-linux = {
+      url = "https://github.com/k0sproject/k0s/releases/download/v1.30.4+k0s.0/k0s-v1.30.4+k0s.0-arm";
+      hash = "sha256-e9YpqLUVxlnabdjdaA4q963Li0BURCQ/Xa3oxTeh7Bo=";
+    };
+    aarch64-linux = {
+      url = "https://github.com/k0sproject/k0s/releases/download/v1.30.4+k0s.0/k0s-v1.30.4+k0s.0-arm64";
+      hash = "sha256-N1dhnQkgyUczDO0RRvEIoRbFXO4gpUuvuLayjb6eTdA=";
+    };
+    x86_64-linux = {
+      url = "https://github.com/k0sproject/k0s/releases/download/v1.30.4+k0s.0/k0s-v1.30.4+k0s.0-amd64";
+      hash = "sha256-cOPWukAEOiSFtmZQ7JLgHjfq9dkYyCKMtdvXcBKNKfk=";
+    };
+  };
+}
diff --git a/pkgs/applications/networking/cluster/k0s/default.nix b/pkgs/applications/networking/cluster/k0s/default.nix
new file mode 100644
index 000000000000..aed508cefd9b
--- /dev/null
+++ b/pkgs/applications/networking/cluster/k0s/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  pkgs,
+  buildPackages,
+  fetchurl,
+  installShellFiles,
+  testers,
+}:
+let
+  releases = {
+    k0s_1_30 = import ./1_30.nix;
+  };
+in
+builtins.mapAttrs (
+  name: release:
+  stdenv.mkDerivation rec {
+    pname = "k0s";
+    inherit (release) version;
+
+    src = fetchurl {
+      inherit
+        (release.srcs."${stdenv.hostPlatform.system}"
+          or (throw "Missing source for host system: ${stdenv.hostPlatform.system}")
+        )
+        url
+        hash
+        ;
+    };
+
+    nativeBuildInputs = [ installShellFiles ];
+
+    phases = [ "installPhase" ];
+
+    installPhase =
+      let
+        k0s =
+          if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+            placeholder "out"
+          else
+            buildPackages."${name}";
+      in
+      ''
+        install -m 755 -D -- "$src" "$out"/bin/k0s
+
+        # Generate shell completions
+        installShellCompletion --cmd k0s \
+          --bash <(${k0s}/bin/k0s completion bash) \
+          --fish <(${k0s}/bin/k0s completion fish) \
+          --zsh <(${k0s}/bin/k0s completion zsh)
+      '';
+
+    passthru.tests.version = testers.testVersion {
+      package = pkgs."${name}";
+      command = "k0s version";
+      version = "v${version}";
+    };
+
+    passthru.updateScript = ./update-script.bash;
+
+    meta = with lib; {
+      description = "k0s - The Zero Friction Kubernetes";
+      homepage = "https://k0sproject.io";
+      license = licenses.asl20;
+      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+      mainProgram = "k0s";
+      maintainers = with maintainers; [ twz123 ];
+      platforms = builtins.attrNames release.srcs;
+    };
+  }
+) releases
diff --git a/pkgs/applications/networking/cluster/k0s/update-script.bash b/pkgs/applications/networking/cluster/k0s/update-script.bash
new file mode 100755
index 000000000000..e37b764d0bf8
--- /dev/null
+++ b/pkgs/applications/networking/cluster/k0s/update-script.bash
@@ -0,0 +1,90 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils go gh nix-prefetch
+
+set -euo pipefail
+
+list_k0s_releases() {
+  #shellcheck disable=SC2016
+  local query='.[] | select(.prerelease == false and .draft == false) | .tag_name | select(startswith($ENV.VERSION_PREFIX))'
+  VERSION_PREFIX="v$1" gh api -X GET /repos/k0sproject/k0s/releases -F per_page=100 --paginate --jq "$query"
+}
+
+k0s_sort() {
+  go run github.com/k0sproject/version/cmd/k0s_sort@v0.6.0
+}
+
+latest_release() {
+  list_k0s_releases "$1" | k0s_sort | tail -1
+}
+
+hash_file() {
+  local sha256
+  sha256=$(nix-prefetch-url --quiet "$1")
+  nix hash to-sri --type sha256 "$sha256"
+}
+
+main() {
+  k0sMajorMinor=$(echo "$UPDATE_NIX_OLD_VERSION" | cut -d . -f1,2)
+  [ -n "$k0sMajorMinor" ] || {
+    echo Failed to determine k0s minor version >&2
+    exit 1
+  }
+
+  latestRelease=$(latest_release "$k0sMajorMinor")
+  latestRelease=${latestRelease#v}
+  [ -n "$latestRelease" ] || {
+    echo Failed to find latest k0s release >&2
+    exit 1
+  }
+
+  [ "$latestRelease" != "$UPDATE_NIX_OLD_VERSION" ] || {
+    # already up to date
+    exit 0
+  }
+
+  local -A archs
+  archs['x86_64-linux']=amd64
+  archs['aarch64-linux']=arm64
+  archs['armv7l-linux']=arm
+
+  local -A urls hashes
+  for arch in "${archs[@]}"; do
+    urls[$arch]="https://github.com/k0sproject/k0s/releases/download/v$latestRelease/k0s-v$latestRelease-$arch"
+    hashes[$arch]=$(hash_file "${urls[$arch]}")
+  done
+
+  packagePath=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd -P)
+  outFile="$packagePath/${k0sMajorMinor/./_}.nix"
+
+  {
+    cat <<EOF
+{
+  version = "$latestRelease";
+  srcs = {
+EOF
+    for arch in "${!archs[@]}"; do
+      cat <<EOF
+    $arch = {
+      url = "${urls[${archs[$arch]}]}";
+      hash = "${hashes[${archs[$arch]}]}";
+    };
+EOF
+    done
+    cat <<EOF
+  };
+}
+EOF
+
+  } >"$outFile"
+
+  cat <<EOF
+[{
+  "attrPath": "$UPDATE_NIX_ATTR_PATH",
+  "oldVersion": "$UPDATE_NIX_OLD_VERSION",
+  "newVersion": "$latestRelease",
+  "files": [ "$outFile" ]
+}]
+EOF
+}
+
+main
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40c6d9c5fc75..e74f7b153f5f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30703,6 +30703,11 @@ with pkgs;
 
   jwm-settings-manager = callPackage ../applications/window-managers/jwm/jwm-settings-manager.nix { };
 
+  inherit (callPackage ../applications/networking/cluster/k0s { })
+    k0s_1_30
+  ;
+  k0s = k0s_1_30;
+
   inherit (callPackage ../applications/networking/cluster/k3s { })
     k3s_1_28
     k3s_1_29
