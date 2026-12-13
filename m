From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] losslesscut: update.sh: support updating to unstable version
Date: Sun, 13 Dec 2026 23:28:51 +0000
Message-ID: <602117.patch.1a6f1058b545@nixpkgs.nixlore.dev>
In-Reply-To: <602117@nixpkgs.nixlore.dev>
References: <602117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602117/commits/1a6f1058b545d728d0fa759af50439b528b671e9
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Argbash 2.11.0
---
 pkgs/by-name/lo/losslesscut/update.sh | 52 +++++++++++++++++++++++++--
 1 file changed, 50 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/losslesscut/update.sh b/pkgs/by-name/lo/losslesscut/update.sh
index c8274c02826c..b4149ef7c062 100755
--- a/pkgs/by-name/lo/losslesscut/update.sh
+++ b/pkgs/by-name/lo/losslesscut/update.sh
@@ -4,7 +4,7 @@
 set -eou pipefail
 
 # ARGBASH_SET_INDENT([  ])
-# ARG_OPTIONAL_SINGLE([version],[],[Version to update to],[])
+# ARG_OPTIONAL_SINGLE([version],[],[Version (or unstable revision) to update to],[])
 # ARG_HELP([])
 # ARGBASH_GO()
 # needed because of Argbash --> m4_ignore([
@@ -36,7 +36,7 @@ _arg_version=
 print_help()
 {
   printf 'Usage: %s [--version <arg>] [-h|--help]\n' "$0"
-  printf '\t%s\n' "--version: Version to update to (no default)"
+  printf '\t%s\n' "--version: Version (or unstable revision) to update to (no default)"
   printf '\t%s\n' "-h, --help: Prints help"
 }
 
@@ -100,6 +100,54 @@ tagVersionCode="tag = \"$tagPrefix\${finalAttrs.version}\";"
 newVersion=
 if [[ -n "$_arg_version" ]]; then
   newVersion=$_arg_version
+  echo "nevVersion is specified as $newVersion" >&2
+  if ! [[ "$newVersion" =~ [.] ]]; then
+    newRev=$newVersion
+    postCheckout_previousTag="
+      previousTag=\$(git -C \"\$dir\" describe --tags --match=\"$tagPrefix[0-9]*\" --abbrev=0 \"$newRev\")
+      echo \"// previousTag=\$previousTag\"
+    "
+    prefetchedText=$(NIX_PREFETCH_GIT_CHECKOUT_HOOK="$postCheckout_previousTag" nix-prefetch-git --fetch-tags --deepClone --rev "$newRev" --url https://github.com/mifi/lossless-cut.git | tee /dev/stderr)
+    previousTagLine=$(grep "^// previousTag=" <<< "$prefetchedText") || {
+      case "$?" in
+      1)
+        echo "previousTag line not found in prefetchedText" >&2
+        exit 1
+        ;;
+      2)
+        exit 2
+        ;;
+      esac
+    }
+    if [[ "$previousTagLine" =~ ^//[[:space:]]previousTag=(.+)$ ]]; then
+      previousTag="${BASH_REMATCH[1]}"
+      previousVersion="${previousTag/$tagPrefix/}"
+    else
+      echo "Failed to parse nix-prefetched-git postCheckout previousTag line." >&2
+      exit 1
+    fi
+    prefetchedJSON=$(sed '/^\/\/ previousTag=/d' <<< "$prefetchedText")
+    echo "prefetchedJSON is $prefetchedJSON"
+    newTimestamp="$(jq -r .date <<< "$prefetchedJSON")"
+    if [[ "$newTimestamp" =~ ^([0-9]{4}-[0-9]{2}-[0-9]{2})T ]]; then
+      newDate="${BASH_REMATCH[1]}"
+    else
+      echo "Failed to parse nix-prefetched-git .date attribute." >&2
+      exit 1
+    fi
+    newVersion="$previousVersion-unstable-$newDate"
+    newRevCode="rev = \"$newRev\";"
+    if [[ "$UPDATE_NIX_OLD_VERSION" =~ [.] ]]; then
+      echo "Replacing $tagVersionCode with $newRevCode" >&2
+      sed -i "s/$tagVersionCode/$newRevCode/g" "$packageFilePath"
+    else
+      oldRev=$UPDATE_NIX_OLD_VERSION
+      oldRevCode="rev = \"$oldRev\";"
+      echo "Replacing $oldRevCode with $newRevCode" >&2
+      sed -i "s/$oldRevCode/$newRevCode/g" "$packageFilePath"
+    fi
+    echo "$newVersion is $newVersion" >&2
+  fi
 else
   latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/mifi/lossless-cut/releases/latest | jq -r '.name')
   if [[ "$UPDATE_NIX_OLD_VERSION" != *-unstable-* ]]; then
