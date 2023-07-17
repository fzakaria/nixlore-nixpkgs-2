From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] unstableGitUpdater: add deepClone argument for non shallow clones
Date: Mon, 17 Jul 2023 03:57:02 +0000
Message-ID: <243902.patch.4735f8603fc1@nixpkgs.nixlore.dev>
In-Reply-To: <243902@nixpkgs.nixlore.dev>
References: <243902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243902/commits/4735f8603fc15b69b17b73ac2f64c1a0ed6a471e
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/common-updater/unstable-updater.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
index f8944222a8d5..65b1f8e60da5 100644
--- a/pkgs/common-updater/unstable-updater.nix
+++ b/pkgs/common-updater/unstable-updater.nix
@@ -12,6 +12,7 @@
 , branch ? null
 , stableVersion ? false # Use version format according to RFC 107 (i.e. LAST_TAG+date=YYYY-MM-DD)
 , tagPrefix ? "" # strip this prefix from a tag name when using stable version
+, deepClone ? false
 }:
 
 let
@@ -39,6 +40,9 @@ let
           --tag-prefix=*)
             tag_prefix="''${flag#*=}"
             ;;
+          --deep-clone)
+            deep_clone=1
+            ;;
           *)
             echo "$0: unknown option ‘''${flag}’"
             exit 1
@@ -58,9 +62,12 @@ let
 
     cloneArgs=(
       --bare
-      --depth=1
     )
 
+    if [[ "$deep_clone" != "1" ]]; then
+        cloneArgs+=(--depth=1)
+    fi
+
     if [[ -n "$branch" ]]; then
         cloneArgs+=(--branch="$branch")
     fi
@@ -109,4 +116,6 @@ in [
 ] ++ lib.optionals stableVersion [
   "--use-stable-version"
   "--tag-prefix=${tagPrefix}"
+] ++ lib.optionals deepClone [
+  "--deep-clone"
 ]
