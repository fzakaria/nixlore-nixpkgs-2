From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: reuse the latest release tag for nix-update
Date: Sat, 12 Dec 2026 21:33:44 +0000
Message-ID: <601543.patch.a49282ff32f1@nixpkgs.nixlore.dev>
In-Reply-To: <601543@nixpkgs.nixlore.dev>
References: <601543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601543/commits/a49282ff32f19ae5161aca4ccc601eff45c22bfd
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GitHub releases list can exceed 30 MB and fail with HTTP 504 or an incomplete read. Pass the stable version from the tag already used to resolve buildCommit to nix-update.

Assisted-by: OpenAI Codex (GPT-6.3-astra)
---
 pkgs/by-name/co/codex/package.nix            | 8 --------
 pkgs/by-name/co/codex/update-build-commit.sh | 8 +++++++-
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 2928f54b0747..ed03a3a64383 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -23,7 +23,6 @@
   },
   linkFarm,
   lld,
-  nix-update-script,
   oniguruma,
   pkg-config,
   openssl,
@@ -275,13 +274,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.updateScript = _experimental-update-script-combinators.sequence [
     ./update-build-commit.sh
-    (nix-update-script {
-      extraArgs = [
-        "--use-github-releases"
-        "--version-regex"
-        "^rust-v(\\d+\\.\\d+\\.\\d+)$"
-      ];
-    })
     ./update-librusty.sh
   ];
 
diff --git a/pkgs/by-name/co/codex/update-build-commit.sh b/pkgs/by-name/co/codex/update-build-commit.sh
index 1962e9df2b7c..97cc66193562 100755
--- a/pkgs/by-name/co/codex/update-build-commit.sh
+++ b/pkgs/by-name/co/codex/update-build-commit.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq gnused
+#!nix-shell -i bash -p curl jq gnused nix-update
 # shellcheck shell=bash
 
 set -eu -o pipefail
@@ -9,6 +9,10 @@ package_file="$package_dir/package.nix"
 release=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location \
   "https://api.github.com/repos/openai/codex/releases/latest")
 tag=$(jq --exit-status --raw-output '.tag_name' <<<"$release")
+if [[ ! "$tag" =~ ^rust-v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
+  echo "Unexpected Codex release tag: $tag" >&2
+  exit 1
+fi
 commit=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location \
   "https://api.github.com/repos/openai/codex/commits/$tag" \
   | jq --exit-status --raw-output '.sha')
@@ -16,3 +20,5 @@ commit=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location \
 sed --in-place --regexp-extended \
   "s|buildCommit = \"[0-9a-f]{40}\";|buildCommit = \"$commit\";|" \
   "$package_file"
+
+nix-update --version "${tag#rust-v}" "${UPDATE_NIX_ATTR_PATH:-codex}"
