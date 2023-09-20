From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: option to determine SOURCE_DATE_EPOCH in fetchers
Date: Wed, 20 Sep 2023 07:53:46 +0000
Message-ID: <256270.patch.1d9354d555e7@nixpkgs.nixlore.dev>
In-Reply-To: <256270@nixpkgs.nixlore.dev>
References: <256270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256270/commits/1d9354d555e72cbaef0c76e2b773e3715dcb82e5
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `set-source-date-epoch-to-latest.sh` only correctly populates the
`SOURCE_DATE_EPOCH` environment variable for archives that are unpacked during
the derivation unpack phase. For fetchers that produce the source
already-unpacked, such as `fetchFromGitea` and `fetchFromGitHub`, the timestamp
is lost because the NAR format does not preserve file timestamps.

This change introduces a `keepSourceDate` option (disabled by default) to those
fetchers which instructs them to retain the archive timestamp in
`out/nix-support/SOURCE_DATE_EPOCH`, and updates
`set-source-date-epoch-to-latest.sh` to pick it up.

To verify:
* [ ] does this work on darwin?
* [ ] does this work on other filesystem types?
* [ ] is this impacted by timezones anywhere?
* [ ] add tests for gitea(/forgejo/codeberg) fetcher and github fetcher
* [*] check correct FOD behaviour
* [ ] check behaviour for derivations with multiple sources
---
 pkgs/build-support/fetchgit/builder.sh         |  1 +
 pkgs/build-support/fetchgit/default.nix        |  4 ++--
 pkgs/build-support/fetchgit/nix-prefetch-git   | 18 +++++++++++++++++-
 pkgs/build-support/fetchgithub/default.nix     |  4 ++--
 pkgs/build-support/fetchzip/default.nix        |  9 +++++++++
 .../set-source-date-epoch-to-latest.sh         | 10 ++++++++++
 pkgs/test/stdenv/hooks.nix                     | 17 +++++++++++++++++
 7 files changed, 58 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchgit/builder.sh b/pkgs/build-support/fetchgit/builder.sh
index 95176beea8c1..a22e823d54e7 100644
--- a/pkgs/build-support/fetchgit/builder.sh
+++ b/pkgs/build-support/fetchgit/builder.sh
@@ -13,6 +13,7 @@ $SHELL $fetcher --builder --url "$url" --out "$out" --rev "$rev" \
   ${fetchLFS:+--fetch-lfs} \
   ${deepClone:+--deepClone} \
   ${fetchSubmodules:+--fetch-submodules} \
+  ${keepSourceDate:+--keep-source-date} \
   ${sparseCheckout:+--sparse-checkout "$sparseCheckout"} \
   ${nonConeMode:+--non-cone-mode} \
   ${branchName:+--branch-name "$branchName"}
diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index fd267fe34de8..3519c4f17804 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -28,6 +28,7 @@ lib.makeOverridable (lib.fetchers.withNormalizedHash { } (
   postFetch ? ""
 , preferLocalBuild ? true
 , fetchLFS ? false
+, keepSourceDate ? false
 , # Shell code to build a netrc file for BASIC auth
   netrcPhase ? null
 , # Impure env vars (https://nixos.org/nix/manual/#sec-advanced-attributes)
@@ -100,7 +101,7 @@ stdenvNoCC.mkDerivation {
   # > from standard in as a newline-delimited list instead of from the arguments.
   sparseCheckout = builtins.concatStringsSep "\n" sparseCheckout;
 
-  inherit url leaveDotGit fetchLFS fetchSubmodules deepClone branchName nonConeMode postFetch;
+  inherit url leaveDotGit fetchLFS fetchSubmodules deepClone keepSourceDate branchName nonConeMode postFetch;
   rev = revWithTag;
 
   postHook = if netrcPhase == null then null else ''
@@ -115,7 +116,6 @@ stdenvNoCC.mkDerivation {
     "GIT_PROXY_COMMAND" "NIX_GIT_SSL_CAINFO" "SOCKS_SERVER"
   ];
 
-
   inherit preferLocalBuild meta allowedRequisites;
 
   passthru = {
diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 69f35dc3bea0..718b776365a5 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -8,6 +8,7 @@ expHash=
 hashType=$NIX_HASH_ALGO
 deepClone=$NIX_PREFETCH_GIT_DEEP_CLONE
 leaveDotGit=$NIX_PREFETCH_GIT_LEAVE_DOT_GIT
+keepSourceDate=$NIX_PREFETCH_GIT_KEEP_SOURCE_DATE
 fetchSubmodules=
 fetchLFS=
 builder=
@@ -39,6 +40,12 @@ else
     leaveDotGit=true
 fi
 
+if test "$keepSourceDate" != 1; then
+    keepSourceDate=
+else
+    keepSourceDate=true
+fi
+
 usage(){
     echo  >&2 "syntax: nix-prefetch-git [options] [URL [REVISION [EXPECTED-HASH]]]
 
@@ -53,6 +60,7 @@ Options:
       --deepClone     Clone the entire repository.
       --no-deepClone  Make a shallow clone of just the required ref.
       --leave-dotGit  Keep the .git directories.
+      --keep-source-date Keep source date in nix-support/SOURCE_DATE_EPOCH
       --fetch-lfs     Fetch git Large File Storage (LFS) files.
       --fetch-submodules Fetch submodules.
       --builder       Clone as fetchgit does, but url, rev, and out option are mandatory.
@@ -84,6 +92,7 @@ for arg; do
             --leave-dotGit) leaveDotGit=true;;
             --fetch-lfs) fetchLFS=true;;
             --fetch-submodules) fetchSubmodules=true;;
+            --keep-source-date) keepSourceDate=true;;
             --builder) builder=true;;
             -h|--help) usage; exit;;
             *)
@@ -323,6 +332,12 @@ clone_user_rev() {
     humanReadableRev=$(git describe "$fullRev" 2> /dev/null || git describe --tags "$fullRev" 2> /dev/null || echo -- none --)
     commitDate=$(git show -1 --no-patch --pretty=%ci "$fullRev")
     commitDateStrict8601=$(git show -1 --no-patch --pretty=%cI "$fullRev")
+
+    if [ -n "$keepSourceDate" ]; then
+      mkdir nix-support || true
+      git show -1 --no-patch --pretty=%ct "$fullRev" > nix-support/SOURCE_DATE_EPOCH
+    fi
+
     popd >/dev/null
 
     # Allow doing additional processing before .git removal
@@ -401,7 +416,8 @@ print_results() {
   "fetchLFS": $([[ -n "$fetchLFS" ]] && echo true || echo false),
   "fetchSubmodules": $([[ -n "$fetchSubmodules" ]] && echo true || echo false),
   "deepClone": $([[ -n "$deepClone" ]] && echo true || echo false),
-  "leaveDotGit": $([[ -n "$leaveDotGit" ]] && echo true || echo false)
+  "leaveDotGit": $([[ -n "$leaveDotGit" ]] && echo true || echo false),
+  "keepSourceDate: $([[ -n "$keepSourceDate" ]] && echo true || echo false)
 }
 EOF
     fi
diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 6d580b2e0656..4e63104ca6b9 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -6,7 +6,7 @@ lib.makeOverridable (
 , rev ? null
 , name ? "source"
 , fetchSubmodules ? false, leaveDotGit ? null
-, deepClone ? false, private ? false, forceFetchGit ? false
+, deepClone ? false, private ? false, forceFetchGit ? false, keepSourceDate ? false
 , fetchLFS ? false
 , sparseCheckout ? []
 , githubBase ? "github.com", varPrefix ? null
@@ -63,7 +63,7 @@ let
 
   fetcherArgs = (if useFetchGit
     then {
-      inherit tag rev deepClone fetchSubmodules sparseCheckout fetchLFS; url = gitRepoUrl;
+      inherit tag rev deepClone keepSourceDate fetchSubmodules sparseCheckout fetchLFS; url = gitRepoUrl;
     } // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
     else {
       url = "${baseUrl}/archive/${revWithTag}.tar.gz";
diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index dfd632192586..666a9ae6f2cc 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -28,6 +28,9 @@
   # an appropriate unpacking tool.
   extension ? null,
 
+  # put the archive timestamp into $out/nix-support/SOURCE_DATE_EPOCH
+  keepSourceDate ? false,
+
   # the rest are given to fetchurl as is
   ...
 }@args:
@@ -91,6 +94,11 @@ fetchurl (
             mv "$unpackDir" "$out"
           ''
       )
+      + (lib.optionalString keepSourceDate ''
+        stat -c '%Y' "$out" > SOURCE_DATE_EPOCH
+        mkdir -p $out/nix-support
+        mv SOURCE_DATE_EPOCH $out/nix-support
+      '')
       + ''
         ${postFetch}
         ${extraPostFetch}
@@ -105,5 +113,6 @@ fetchurl (
     "postFetch"
     "extension"
     "nativeBuildInputs"
+    "keepSourceDate"
   ]
 )
diff --git a/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh b/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
index a9a0dc689086..49489d91cb97 100644
--- a/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
+++ b/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
@@ -4,6 +4,16 @@ updateSourceDateEpoch() {
     #   https://salsa.debian.org/reproducible-builds/diffoscope/-/issues/378
     [[ $path == -* ]] && path="./$path"
 
+    # If a derivation can reliably determine the source date,
+    # it can pass along this information in /nix-support/SOURCE_DATE_EPOCH
+    # (as any file timestamps are cleared from the NAR format)
+    if [ -f "$1/nix-support/SOURCE_DATE_EPOCH" ]; then
+        local time=$(cat "$1/nix-support/SOURCE_DATE_EPOCH")
+        echo "setting SOURCE_DATE_EPOCH to timestamp $time from $1/nix-support/SOURCE_DATE_EPOCH"
+        export SOURCE_DATE_EPOCH="$time"
+        return
+    fi
+
     # Get the last modification time of all regular files, sort them,
     # and get the most recent. Maybe we should use
     # https://github.com/0-wiz-0/findnewest here.
diff --git a/pkgs/test/stdenv/hooks.nix b/pkgs/test/stdenv/hooks.nix
index 6a419ab51e5d..dbd0dc95b3d9 100644
--- a/pkgs/test/stdenv/hooks.nix
+++ b/pkgs/test/stdenv/hooks.nix
@@ -139,5 +139,22 @@
       touch $out
     '';
   };
+  set-source-date-epoch-to-recorded = stdenv.mkDerivation {
+    name = "test-set-source-date-epoch-to-recorded";
+    buildCommand = ''
+      sourceRoot=$NIX_BUILD_TOP/source
+      mkdir -p $sourceRoot/nix-support
+      # Even when an older (unchanged) or newer (generated?) date
+      # is found in the repo timestamps:
+      touch --date=1/1/2014 $sourceRoot/foo
+      touch --date=1/1/2016 $sourceRoot/foo
+      echo 1420070400 > $sourceRoot/nix-support/SOURCE_DATE_EPOCH
+
+      _updateSourceDateEpochFromSourceRoot
+
+      [[ $SOURCE_DATE_EPOCH == "1420070400" ]]
+      touch $out
+    '';
+  };
   # TODO: add strip
 }
