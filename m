From: "anntnzrb" <anntnzrb@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bgrep: init at 0.1.7
Date: Sun, 13 Dec 2026 03:59:26 +0000
Message-ID: <601663.patch.ce949947f113@nixpkgs.nixlore.dev>
In-Reply-To: <601663@nixpkgs.nixlore.dev>
References: <601663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601663/commits/ce949947f11319e54e25dca4277f274376f877d8
X-GitHub-Login: anntnzrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bg/bgrep/package.nix | 74 +++++++++++++++++++++++++++++++
 pkgs/by-name/bg/bgrep/update.sh   | 18 ++++++++
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/bg/bgrep/package.nix
 create mode 100755 pkgs/by-name/bg/bgrep/update.sh

diff --git a/pkgs/by-name/bg/bgrep/package.nix b/pkgs/by-name/bg/bgrep/package.nix
new file mode 100644
index 000000000000..20cea36384d2
--- /dev/null
+++ b/pkgs/by-name/bg/bgrep/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  versionCheckHook,
+}:
+
+let
+  # Upstream publishes prebuilt binaries only; no source is available.
+  # x86_64-linux uses the baseline build because the default one requires AVX2 (x86-64-v3).
+  platforms = {
+    x86_64-linux = {
+      target = "linux-x86_64-baseline";
+      hash = "sha256-qQsEt1fF4GBmx68c5Xg7eWAQaB8+yBf9LEtC5OK1fVk=";
+    };
+    aarch64-linux = {
+      target = "linux-arm64";
+      hash = "sha256-Q6QtZNHYZcMejGjX8oy9fl5oRopHqoIuryuo9cgHmQc=";
+    };
+    # The upstream binary targets macOS 15.0 or newer (LC_BUILD_VERSION minos).
+    aarch64-darwin = {
+      target = "macos-arm64";
+      hash = "sha256-cD7IN1UU09+XZuVbbR+0gIvi/kpDbyrfoL5vq3diGIA=";
+    };
+  };
+  platform =
+    platforms.${stdenvNoCC.hostPlatform.system}
+      or (throw "bgrep: unsupported system ${stdenvNoCC.hostPlatform.system}");
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "bgrep";
+  version = "0.1.7";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://blood-lang.org/releases/bgrep/v${finalAttrs.version}/bgrep-${finalAttrs.version}-${platform.target}.tar.gz";
+    inherit (platform) hash;
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 bgrep -t $out/bin
+    install -Dm644 LICENSE UNICODE-LICENSE.txt -t $out/share/licenses/bgrep
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Recursive line-oriented searcher compatible with ripgrep";
+    homepage = "https://blood-lang.org/bgrep";
+    changelog = "https://blood-lang.org/changelog#bgrep";
+    license = lib.licenses.AND [
+      lib.licenses.mit
+      lib.licenses.unicode-30
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ anntnzrb ];
+    platforms = lib.attrNames platforms;
+    mainProgram = "bgrep";
+  };
+})
diff --git a/pkgs/by-name/bg/bgrep/update.sh b/pkgs/by-name/bg/bgrep/update.sh
new file mode 100755
index 000000000000..005c8b090ee8
--- /dev/null
+++ b/pkgs/by-name/bg/bgrep/update.sh
@@ -0,0 +1,18 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+set -euo pipefail
+
+manifest=$(curl -sfL https://blood-lang.org/releases/bgrep/latest.json)
+version=$(jq -r .version <<<"$manifest")
+
+declare -A targets=(
+  [x86_64-linux]=linux-x86_64-baseline
+  [aarch64-linux]=linux-arm64
+  [aarch64-darwin]=macos-arm64
+)
+
+for system in "${!targets[@]}"; do
+  sha256=$(jq -r --arg target "${targets[$system]}" '.targets[$target].sha256' <<<"$manifest")
+  hash=$(nix-hash --type sha256 --to-sri "$sha256")
+  update-source-version bgrep "$version" "$hash" --system="$system" --ignore-same-version
+done
