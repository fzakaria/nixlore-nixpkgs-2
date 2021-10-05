From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions: refac personal maintainer tools
Date: Tue, 05 Oct 2021 03:30:55 +0000
Message-ID: <140559.patch.e05951134839@nixpkgs.nixlore.dev>
In-Reply-To: <140559@nixpkgs.nixlore.dev>
References: <140559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140559/commits/e059511348392e9be3ff6db448b2960d71aab405
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move existing `ms-dotnettools-csharp/update-bin-srcs-lib.sh`
bash lib under a `_maintainers` dir which should be used for common
maintainer tools (intended to be reused by more than a single
extension derivation).
---
 .../_maintainers/update-bin-srcs-lib.sh       | 156 ++++++++++++++++++
 .../update-bin-srcs-lib.sh                    | 154 -----------------
 2 files changed, 156 insertions(+), 154 deletions(-)
 create mode 100755 pkgs/misc/vscode-extensions/_maintainers/update-bin-srcs-lib.sh
 delete mode 100755 pkgs/misc/vscode-extensions/ms-dotnettools-csharp/update-bin-srcs-lib.sh

diff --git a/pkgs/misc/vscode-extensions/_maintainers/update-bin-srcs-lib.sh b/pkgs/misc/vscode-extensions/_maintainers/update-bin-srcs-lib.sh
new file mode 100755
index 000000000000..f3058755d6a2
--- /dev/null
+++ b/pkgs/misc/vscode-extensions/_maintainers/update-bin-srcs-lib.sh
@@ -0,0 +1,156 @@
+#!/usr/bin/env bash
+
+prefetchExtensionZip() {
+  declare publisher="${1?}"
+  declare name="${2?}"
+  declare version="${3?}"
+
+  1>&2 echo
+  1>&2 echo "------------- Downloading extension ---------------"
+
+  declare extZipStoreName="${publisher}-${name}.zip"
+  declare extUrl="https://${publisher}.gallery.vsassets.io/_apis/public/gallery/publisher/${publisher}/extension/${name}/${version}/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage";
+  1>&2 echo "extUrl='$extUrl'"
+  declare nixPrefetchArgs=( --name "$extZipStoreName" --print-path "$extUrl" )
+
+  1>&2 printf "$ nix-prefetch-url"
+  1>&2 printf " %q" "${nixPrefetchArgs[@]}"
+  1>&2 printf " 2> /dev/null\n"
+  declare zipShaWStorePath
+  zipShaWStorePath=$(nix-prefetch-url "${nixPrefetchArgs[@]}" 2> /dev/null)
+
+  1>&2 echo "zipShaWStorePath='$zipShaWStorePath'"
+  echo "$zipShaWStorePath"
+}
+
+
+prefetchExtensionUnpacked() {
+  declare publisher="${1?}"
+  declare name="${2?}"
+  declare version="${3?}"
+
+  declare zipShaWStorePath
+  zipShaWStorePath="$(prefetchExtensionZip "$publisher" "$name" "$version")"
+
+  declare zipStorePath
+  zipStorePath="$(echo "$zipShaWStorePath" | tail -n1)"
+  1>&2 echo "zipStorePath='$zipStorePath'"
+
+  function rm_tmpdir() {
+    1>&2 printf "rm -rf -- %q\n" "$tmpDir"
+    rm -rf -- "$tmpDir"
+    unset tmpDir
+    trap - INT TERM HUP EXIT
+  }
+  function make_trapped_tmpdir() {
+    tmpDir=$(mktemp -d)
+    trap rm_tmpdir INT TERM HUP EXIT
+  }
+
+  1>&2 echo
+  1>&2 echo "------------- Unpacking extension ---------------"
+
+  make_trapped_tmpdir
+  declare unzipArgs=( -q -d "$tmpDir" "$zipStorePath" )
+  1>&2 printf "$ unzip"
+  1>&2 printf " %q" "${unzipArgs[@]}"
+  1>&2 printf "\n"
+  unzip "${unzipArgs[@]}"
+
+  declare unpackedStoreName="${publisher}-${name}"
+
+  declare unpackedStorePath
+  unpackedStorePath="$(nix add-to-store -n "$unpackedStoreName" "$tmpDir")"
+  declare unpackedSha256
+  unpackedSha256="$(nix hash-path --base32 --type sha256 "$unpackedStorePath")"
+  1>&2 echo "unpackedStorePath='$unpackedStorePath'"
+  1>&2 echo "unpackedSha256='$unpackedSha256'"
+
+  rm_tmpdir
+
+  echo "$unpackedSha256"
+  echo "$unpackedStorePath"
+}
+
+
+prefetchExtensionJson() {
+  declare publisher="${1?}"
+  declare name="${2?}"
+  declare version="${3?}"
+
+  declare unpackedShaWStorePath
+  unpackedShaWStorePath="$(prefetchExtensionUnpacked "$publisher" "$name" "$version")"
+
+  declare unpackedStorePath
+  unpackedStorePath="$(echo "$unpackedShaWStorePath" | tail -n1)"
+  1>&2 echo "unpackedStorePath='$unpackedStorePath'"
+
+  declare jsonShaWStorePath
+  jsonShaWStorePath=$(nix-prefetch-url --print-path "file://${unpackedStorePath}/extension/package.json" 2> /dev/null)
+
+  1>&2 echo "jsonShaWStorePath='$jsonShaWStorePath'"
+  echo "$jsonShaWStorePath"
+}
+
+
+formatExtRuntimeDeps() {
+  declare publisher="${1?}"
+  declare name="${2?}"
+  declare version="${3?}"
+
+  declare jsonShaWStorePath
+  jsonShaWStorePath="$(prefetchExtensionJson "$publisher" "$name" "$version")"
+
+  declare jsonStorePath
+  jsonStorePath="$(echo "$jsonShaWStorePath" | tail -n1)"
+  1>&2 echo "jsonStorePath='$jsonStorePath'"
+
+  declare jqQuery
+  jqQuery=$(cat <<'EOF'
+.runtimeDependencies
+| map(select(.platforms[] | in({"linux": null})))
+| map(select(.architectures[] | in({"x86_64": null})))
+| .[] | {
+  (.id + "__" + (.architectures[0]) + "-" + (.platforms[0])):
+    {installPath, binaries, urls: [.url, .fallbackUrl] | map(select(. != null))}
+}
+EOF
+)
+
+  1>&2 printf "$ cat %q | jq '%s'\n" "$jsonStorePath" "$jqQuery"
+  cat "$jsonStorePath" | jq "$jqQuery"
+}
+
+
+computeExtRtDepChecksum() {
+  declare rtDepJsonObject="${1?}"
+  declare url
+  url="$(echo "$rtDepJsonObject" | jq -j '.[].urls[0]')"
+  declare sha256
+  1>&2 printf "$ nix-prefetch-url '%s'\n" "$url"
+  sha256="$(nix-prefetch-url "$url")"
+  1>&2 echo "$sha256"
+  echo "$sha256"
+}
+
+
+computeAndAttachExtRtDepsChecksums() {
+  while read -r rtDepJsonObject; do
+    declare sha256
+    sha256="$(computeExtRtDepChecksum "$rtDepJsonObject")"
+    echo "$rtDepJsonObject" | jq --arg sha256 "$sha256" '.[].sha256 = $sha256'
+  done < <(cat - | jq  -c '.')
+}
+
+
+jqStreamToJson() {
+  cat - | jq --slurp '. | add'
+}
+
+
+jsonToNix() {
+  # TODO: Replacing this non functional stuff with a proper json to nix
+  # implementation would allow us to produce a 'rt-deps-bin-srcs.nix' file instead.
+  false
+  cat - | sed -E -e 's/": /" = /g' -e 's/,$/;/g' -e 's/  }$/  };/g'  -e 's/  ]$/  ];/g'
+}
diff --git a/pkgs/misc/vscode-extensions/ms-dotnettools-csharp/update-bin-srcs-lib.sh b/pkgs/misc/vscode-extensions/ms-dotnettools-csharp/update-bin-srcs-lib.sh
deleted file mode 100755
index ad494a37908a..000000000000
--- a/pkgs/misc/vscode-extensions/ms-dotnettools-csharp/update-bin-srcs-lib.sh
+++ /dev/null
@@ -1,154 +0,0 @@
-#!/usr/bin/env bash
-
-prefetchExtensionZip() {
-  declare publisher="${1?}"
-  declare name="${2?}"
-  declare version="${3?}"
-
-  1>&2 echo
-  1>&2 echo "------------- Downloading extension ---------------"
-
-  declare extZipStoreName="${publisher}-${name}.zip"
-  declare extUrl="https://${publisher}.gallery.vsassets.io/_apis/public/gallery/publisher/${publisher}/extension/${name}/${version}/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage";
-  1>&2 echo "extUrl='$extUrl'"
-  declare nixPrefetchArgs=( --name "$extZipStoreName" --print-path "$extUrl" )
-
-  1>&2 printf "$ nix-prefetch-url"
-  1>&2 printf " %q" "${nixPrefetchArgs[@]}"
-  1>&2 printf " 2> /dev/null\n"
-  declare zipShaWStorePath
-  zipShaWStorePath=$(nix-prefetch-url "${nixPrefetchArgs[@]}" 2> /dev/null)
-
-  1>&2 echo "zipShaWStorePath='$zipShaWStorePath'"
-  echo "$zipShaWStorePath"
-}
-
-
-prefetchExtensionUnpacked() {
-  declare publisher="${1?}"
-  declare name="${2?}"
-  declare version="${3?}"
-
-  declare zipShaWStorePath
-  zipShaWStorePath="$(prefetchExtensionZip "$publisher" "$name" "$version")"
-
-  declare zipStorePath
-  zipStorePath="$(echo "$zipShaWStorePath" | tail -n1)"
-  1>&2 echo "zipStorePath='$zipStorePath'"
-
-  function rm_tmpdir() {
-    1>&2 printf "rm -rf -- %q\n" "$tmpDir"
-    rm -rf -- "$tmpDir"
-    unset tmpDir
-    trap - INT TERM HUP EXIT
-  }
-  function make_trapped_tmpdir() {
-    tmpDir=$(mktemp -d)
-    trap rm_tmpdir INT TERM HUP EXIT
-  }
-
-  1>&2 echo
-  1>&2 echo "------------- Unpacking extension ---------------"
-
-  make_trapped_tmpdir
-  declare unzipArgs=( -q -d "$tmpDir" "$zipStorePath" )
-  1>&2 printf "$ unzip"
-  1>&2 printf " %q" "${unzipArgs[@]}"
-  1>&2 printf "\n"
-  unzip "${unzipArgs[@]}"
-
-  declare unpackedStoreName="${publisher}-${name}"
-
-  declare unpackedStorePath
-  unpackedStorePath="$(nix add-to-store -n "$unpackedStoreName" "$tmpDir")"
-  declare unpackedSha256
-  unpackedSha256="$(nix hash-path --base32 --type sha256 "$unpackedStorePath")"
-  1>&2 echo "unpackedStorePath='$unpackedStorePath'"
-  1>&2 echo "unpackedSha256='$unpackedSha256'"
-
-  rm_tmpdir
-
-  echo "$unpackedSha256"
-  echo "$unpackedStorePath"
-}
-
-
-prefetchExtensionJson() {
-  declare publisher="${1?}"
-  declare name="${2?}"
-  declare version="${3?}"
-
-  declare unpackedShaWStorePath
-  unpackedShaWStorePath="$(prefetchExtensionUnpacked "$publisher" "$name" "$version")"
-
-  declare unpackedStorePath
-  unpackedStorePath="$(echo "$unpackedShaWStorePath" | tail -n1)"
-  1>&2 echo "unpackedStorePath='$unpackedStorePath'"
-
-  declare jsonShaWStorePath
-  jsonShaWStorePath=$(nix-prefetch-url --print-path "file://${unpackedStorePath}/extension/package.json" 2> /dev/null)
-
-  1>&2 echo "jsonShaWStorePath='$jsonShaWStorePath'"
-  echo "$jsonShaWStorePath"
-}
-
-
-formatExtRuntimeDeps() {
-  declare publisher="${1?}"
-  declare name="${2?}"
-  declare version="${3?}"
-
-  declare jsonShaWStorePath
-  jsonShaWStorePath="$(prefetchExtensionJson "$publisher" "$name" "$version")"
-
-  declare jsonStorePath
-  jsonStorePath="$(echo "$jsonShaWStorePath" | tail -n1)"
-  1>&2 echo "jsonStorePath='$jsonStorePath'"
-
-  declare jqQuery
-  jqQuery=$(cat <<'EOF'
-.runtimeDependencies \
-| map(select(.platforms[] | in({"linux": null}))) \
-| map(select(.architectures[] | in({"x86_64": null}))) \
-| .[] | {(.id + "-" + (.architectures[0]) + "-" + (.platforms[0])): \
-{installPath, binaries, urls: [.url, .fallbackUrl]}}
-EOF
-)
-
-  1>&2 printf "$ cat %q | jq '%s'\n" "$jsonStorePath" "$jqQuery"
-  cat "$jsonStorePath" | jq "$jqQuery"
-}
-
-
-computeExtRtDepChecksum() {
-  declare rtDepJsonObject="${1?}"
-  declare url
-  url="$(echo "$rtDepJsonObject" | jq -j '.[].urls[0]')"
-  declare sha256
-  1>&2 printf "$ nix-prefetch-url '%s'\n" "$url"
-  sha256="$(nix-prefetch-url "$url")"
-  1>&2 echo "$sha256"
-  echo "$sha256"
-}
-
-
-computeAndAttachExtRtDepsChecksums() {
-  while read -r rtDepJsonObject; do
-    declare sha256
-    sha256="$(computeExtRtDepChecksum "$rtDepJsonObject")"
-    echo "$rtDepJsonObject" | jq --arg sha256 "$sha256" '.[].sha256 = $sha256'
-  done < <(cat - | jq  -c '.')
-}
-
-
-jqStreamToJson() {
-  cat - | jq --slurp '. | add'
-}
-
-
-jsonToNix() {
-  # TODO: Replacing this non functional stuff with a proper json to nix
-  # implementation would allow us to produce a 'rt-deps-bin-srcs.nix' file instead.
-  false
-  cat - | sed -E -e 's/": /" = /g' -e 's/,$/;/g' -e 's/  }$/  };/g'  -e 's/  ]$/  ];/g'
-}
