From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ida-free: add update script
Date: Wed, 22 Feb 2023 22:10:31 +0000
Message-ID: <217753.patch.dc39c67665c0@nixpkgs.nixlore.dev>
In-Reply-To: <217753@nixpkgs.nixlore.dev>
References: <217753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217753/commits/dc39c67665c0b0572f952d216b7c33f5876d7717
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/ida-free/default.nix       |  2 ++
 .../tools/analysis/ida-free/update.sh         | 26 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100755 pkgs/development/tools/analysis/ida-free/update.sh

diff --git a/pkgs/development/tools/analysis/ida-free/default.nix b/pkgs/development/tools/analysis/ida-free/default.nix
index a7d73974af1a..50f8ce860d2d 100644
--- a/pkgs/development/tools/analysis/ida-free/default.nix
+++ b/pkgs/development/tools/analysis/ida-free/default.nix
@@ -110,6 +110,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     description = "Freeware version of the world's smartest and most feature-full disassembler";
     homepage = "https://hex-rays.com/ida-free/";
diff --git a/pkgs/development/tools/analysis/ida-free/update.sh b/pkgs/development/tools/analysis/ida-free/update.sh
new file mode 100755
index 000000000000..75a3ceb4e045
--- /dev/null
+++ b/pkgs/development/tools/analysis/ida-free/update.sh
@@ -0,0 +1,26 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash -p bash curl jq
+
+set -e
+
+urls=(
+  https://out7.hex-rays.com/files/idafree82_linux.run
+  https://out7.hex-rays.com/files/idafree82_mac.app.zip
+  https://out7.hex-rays.com/files/arm_idafree82_mac.app.zip
+)
+
+archs=(
+  x86_64-linux
+  x86_64-darwin
+  aarch64-darwin
+)
+
+hashes=()
+for u in "${urls[@]}"; do
+  hash=$(nix-prefetch-url $u)
+  hashes=("${hashes[@]}" "$hash")
+done
+
+for ((i = 0; i < ${#urls[@]}; i++)); do
+  echo '{"key":"'${archs[i]}'", "value":{"url":"'${urls[i]}'", "sha256":"'${hashes[i]}'"}}'
+done | jq -s from_entries >pkgs/development/tools/analysis/ida-free/srcs.json
