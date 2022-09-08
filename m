From: "Charles Duffy" <charles@dyfis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuget-to-nix: add support for powershellgallery.com OData API (#190202)
Date: Thu, 08 Sep 2022 00:11:25 +0000
Message-ID: <190219.patch.a9ad4cc6202c@nixpkgs.nixlore.dev>
In-Reply-To: <190219@nixpkgs.nixlore.dev>
References: <190219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190219/commits/a9ad4cc6202c326d27cac6ed5f713820779747ea
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/nuget-to-nix/default.nix           |  8 ++-
 .../dotnet/nuget-to-nix/nuget-to-nix.sh       | 70 +++++++++++++------
 2 files changed, 53 insertions(+), 25 deletions(-)

diff --git a/pkgs/build-support/dotnet/nuget-to-nix/default.nix b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
index e3a3e45ac20c..cbf9eaafd3da 100644
--- a/pkgs/build-support/dotnet/nuget-to-nix/default.nix
+++ b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
@@ -9,6 +9,7 @@
 , jq
 , curl
 , gnugrep
+, xmlstarlet
 }:
 
 runCommandLocal "nuget-to-nix" {
@@ -17,13 +18,14 @@ runCommandLocal "nuget-to-nix" {
     inherit runtimeShell;
 
     binPath = lib.makeBinPath [
-      nix
       coreutils
+      curl
       findutils
+      gnugrep
       gnused
       jq
-      curl
-      gnugrep
+      nix
+      xmlstarlet
     ];
   };
 
diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
index ca0a63b3cd20..88a4386f36c0 100755
--- a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
+++ b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
@@ -1,6 +1,8 @@
 #!@runtimeShell@
+# shellcheck shell=bash
 
-set -euo pipefail
+[[ ${debug:-} ]] && { PS4=':$LINENO+'; set -x; }
+set -o pipefail
 
 export PATH="@binPath@"
 
@@ -10,35 +12,59 @@ if [ $# -eq 0 ]; then
 fi
 
 pkgs=$1
-exclusions="${2:-/dev/null}"
-tmpfile=$(mktemp /tmp/nuget-to-nix.XXXXXX)
-trap "rm -f ${tmpfile}" EXIT
+exclusions=$2
+tmpfile=$(mktemp -t nuget-to-nix.XXXXXX) || exit
+trap 'rm -f "$tmpfile"' EXIT
 
-declare -A nuget_sources_cache
+# open tmpfile for stdout after making a backup of the original
+# this way we don't need to reopen the output file every time we want to echo a single line into it
+exec {orig_stdout_fd}>&1 >"$tmpfile" || exit
 
-echo "{ fetchNuGet }: ["
+# cache nuget-formatted JSON index files
+declare -A nuget_sources_cache || exit
 
-while read pkg_spec; do
-  { read pkg_name; read pkg_version; } < <(
-    # Build version part should be ignored: `3.0.0-beta2.20059.3+77df2220` -> `3.0.0-beta2.20059.3`
-    sed -nE 's/.*<id>([^<]*).*/\1/p; s/.*<version>([^<+]*).*/\1/p' "$pkg_spec")
+while IFS= read -r -d '' pkg_spec; do : pkg_spec="$pkg_spec"
+  { read -r pkg_name && read -r pkg_version; } < <(
+    xmlstarlet sel -t -m '/*[local-name()="package"]/*[local-name()="metadata"]' -v './*[local-name()="id"]' -n -v './*[local-name()="version"]' -n <"$pkg_spec"
+  ) || exit
+  [[ $pkg_name && $pkg_version ]] || { echo "ERROR: Unable to extract package name and version from $pkg_spec" >&2; exit 1; }
 
-  if grep "$pkg_name" "$exclusions" > /dev/null; then
-    continue
+  # note use of grep -Fx so we only count a complete, exact line match; otherwise we could have false substring matches or regexes that treat a name as a regex
+  if [[ $exclusions ]]; then
+    grep -qFxe "$pkg_name" "$exclusions" && continue
   fi
 
-  pkg_sha256="$(nix-hash --type sha256 --flat --base32 "$(dirname "$pkg_spec")"/*.nupkg)"
+  pkg_sha256="$(nix-hash --type sha256 --flat --base32 "${pkg_spec%/*}"/*.nupkg)" || exit
+  pkg_src="$(jq --raw-output '.source' "${pkg_spec%/*}/.nupkg.metadata")" || exit
 
-  pkg_src="$(jq --raw-output '.source' "$(dirname "$pkg_spec")/.nupkg.metadata")"
-  if [[ $pkg_src != https://api.nuget.org/* ]] && [[ ! -d $pkg_src ]]; then
-    pkg_source_url="${nuget_sources_cache[$pkg_src]:=$(curl -n --fail "$pkg_src" | jq --raw-output '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"')}"
-    pkg_url="$pkg_source_url${pkg_name,,}/${pkg_version,,}/${pkg_name,,}.${pkg_version,,}.nupkg"
-    echo "  (fetchNuGet { pname = \"$pkg_name\"; version = \"$pkg_version\"; sha256 = \"$pkg_sha256\"; url = \"$pkg_url\"; })" >> ${tmpfile}
+  if [[ -d $pkg_src ]]; then
+    # source is a local filesystem, not a a URL
+    echo "  (fetchNuGet { pname = \"$pkg_name\"; version = \"$pkg_version\"; sha256 = \"$pkg_sha256\"; })" || exit
   else
-    echo "  (fetchNuGet { pname = \"$pkg_name\"; version = \"$pkg_version\"; sha256 = \"$pkg_sha256\"; })" >> ${tmpfile}
+    case $pkg_src in
+      https://api.nuget.org/*)
+        # default repository; no explicit URL required
+        echo "  (fetchNuGet { pname = \"$pkg_name\"; version = \"$pkg_version\"; sha256 = \"$pkg_sha256\"; })" || exit
+        ;;
+      https://www.powershellgallery.com/api/v2/*)
+        # using an OData API instead of the nuget service index format
+        pkg_xml=$(curl -n --fail "https://www.powershellgallery.com/api/v2/Packages(Id='$pkg_name',Version='$pkg_version')") || exit
+        pkg_url=$(xmlstarlet sel -N a=http://www.w3.org/2005/Atom -t -m /a:entry/a:content -v ./@src -n <<<"$pkg_xml") && [[ $pkg_url ]] || exit
+        echo "  (fetchNuGet { pname = \"$pkg_name\"; version = \"$pkg_version\"; sha256 = \"$pkg_sha256\"; url = \"$pkg_url\"; })" || exit
+        ;;
+      *)
+        # unrecognized repository; assume pkg_src is a nuget service index
+        pkg_source_url="${nuget_sources_cache[$pkg_src]:=$(curl -n --fail "$pkg_src" | jq --raw-output '.resources[] | select(."@type" == "PackageBaseAddress/3.0.0")."@id"')}" || exit
+        pkg_url="$pkg_source_url${pkg_name,,}/${pkg_version,,}/${pkg_name,,}.${pkg_version,,}.nupkg"
+        echo "  (fetchNuGet { pname = \"$pkg_name\"; version = \"$pkg_version\"; sha256 = \"$pkg_sha256\"; url = \"$pkg_url\"; })" || exit
+        ;;
+    esac
   fi
-done < <(find $1 -name '*.nuspec')
+done < <(find "$pkgs" -name '*.nuspec' -print0)
 
-LC_ALL=C sort --ignore-case ${tmpfile}
+exec >&$orig_stdout_fd || exit # redirect stdout back to original destination, closing tmpfile
 
-echo "]"
+# only write the header if we got this far -- if anything failed above, no reason to print it
+echo "{ fetchNuGet }: [" || exit
+LC_ALL=C sort -s --ignore-case <"$tmpfile" || exit
+echo "]" || exit
