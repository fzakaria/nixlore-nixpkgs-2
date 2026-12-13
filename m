From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] losslesscut: update.sh: support updating from unstable version
Date: Sun, 13 Dec 2026 23:28:50 +0000
Message-ID: <602117.patch.f5317ca2647b@nixpkgs.nixlore.dev>
In-Reply-To: <602117@nixpkgs.nixlore.dev>
References: <602117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602117/commits/f5317ca2647b4ff832f50d0fc978a3e2231c57b4
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losslesscut/update.sh | 52 +++++++++++++++++++++++++--
 1 file changed, 49 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/losslesscut/update.sh b/pkgs/by-name/lo/losslesscut/update.sh
index 20d1421ae35b..c8274c02826c 100755
--- a/pkgs/by-name/lo/losslesscut/update.sh
+++ b/pkgs/by-name/lo/losslesscut/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash nix curl coreutils jq nix-update yarn-berry.yarn-berry-fetcher
+#!nix-shell -i bash -p bash nix curl coreutils jq nix-prefetch-git nix-update yarn-berry.yarn-berry-fetcher
 
 set -eou pipefail
 
@@ -94,14 +94,60 @@ if [[ -z "${UPDATE_NIX_OLD_VERSION-}" ]]; then
   export UPDATE_NIX_OLD_VERSION
 fi
 
+packageFilePath=$ROOT/package.nix
+tagPrefix="v"
+tagVersionCode="tag = \"$tagPrefix\${finalAttrs.version}\";"
+newVersion=
 if [[ -n "$_arg_version" ]]; then
   newVersion=$_arg_version
 else
   latestVersion=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/mifi/lossless-cut/releases/latest | jq -r '.name')
-  newVersion=$latestVersion
+  if [[ "$UPDATE_NIX_OLD_VERSION" != *-unstable-* ]]; then
+    newVersion=$latestVersion
+  else
+    echo "Unstable old version $UPDATE_NIX_OLD_VERSION encountered." >&2
+    oldRev=$(nix-instantiate --eval --raw -A "$UPDATE_NIX_ATTR_PATH.src.rev")
+    latestVersionRef=refs/tags/$tagPrefix$latestVersion
+    postCheckout_latestVersion="
+      if ! git -C \"\$dir\" rev-parse \"$oldRev\"; then
+        echo \"$oldRev\" is not part of LosslessCut $latestVersion
+        exit 1
+      fi
+      if ! git -C \"\$dir\" merge-base --is-ancestor \"$oldRev\" \"$latestVersionRef\"; then
+        echo \"$oldRev\" is not part of LosslessCut $latestVersion
+        exit 1
+      fi
+    "
+    postCheckout_newUnstableVersion="
+      if ! git -C \"\$dir\" rev-parse \"$latestVersionRef\"; then
+        echo \"$latestVersionRef\" is not an ancestor of $oldRev
+        exit 1
+      fi
+      commonAncestorRev=\$()
+      if ! git -C \"\$dir\" merge-base --is-ancestor \"$latestVersionRef\" \"$oldRev\"; then
+        echo \"$latestVersionRef\" is not an ancestor of $oldRev
+        exit 1
+      fi
+    "
+    if NIX_PREFETCH_GIT_CHECKOUT_HOOK="$postCheckout_latestVersion" nix-prefetch-git --rev "$latestVersionRef" --deepClone --fetch-tags --url https://github.com/mifi/lossless-cut.git; then
+      newVersion=$latestVersion
+      oldRevCode="rev = \"$oldRev\";"
+      echo "Replacing $oldRevCode with $tagVersionCode" >&2
+      sed -i "s/$oldRevCode/$tagVersionCode/g" "$packageFilePath"
+    elif NIX_PREFETCH_GIT_CHECKOUT_HOOK="$postCheckout_newUnstableVersion" nix-prefetch-git --rev "$oldRev" --deepClone --fetch-tags --url https://github.com/mifi/lossless-cut.git; then
+      oldUnstableVersion=$(nix-instantiate --eval --raw -A "$UPDATE_NIX_ATTR_PATH.version")
+      if [[ "$oldUnstableVersion" =~ ^.+(-unstable-[0-9]{4}-[0-9]{2}-[0-9]{2}) ]]; then
+        newUnstableVersion="$latestVersion${BASH_REMATCH[1]}"
+        newVersion="$newUnstableVersion"
+      else
+        echo "Failed to parse unstable version $oldUnstableVersion" >&2
+        exit 1
+      fi
+    fi
+  fi
 fi
 
-if [[ "$UPDATE_NIX_OLD_VERSION" == "$newVersion" ]]; then
+if [[ -z "$newVersion" ]] || [[ "$UPDATE_NIX_OLD_VERSION" == "$newVersion" ]]; then
   echo "Package losslesscut is up-to-date" >&2
   exit 0
 fi
