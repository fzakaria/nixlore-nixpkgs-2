From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] opentracker: add update script
Date: Wed, 26 Jan 2022 01:38:28 +0000
Message-ID: <156795.patch.78de9cd7c39a@nixpkgs.nixlore.dev>
In-Reply-To: <156795@nixpkgs.nixlore.dev>
References: <156795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156795/commits/78de9cd7c39a36bd10bcf985a84c820da168a480
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

based on mpvScripts.sponsorblock's update script
---
 .../networking/p2p/opentracker/default.nix    |  2 +
 .../networking/p2p/opentracker/update.sh      | 47 +++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100755 pkgs/applications/networking/p2p/opentracker/update.sh

diff --git a/pkgs/applications/networking/p2p/opentracker/default.nix b/pkgs/applications/networking/p2p/opentracker/default.nix
index ac0aeba97215..c1a6f616c1a4 100644
--- a/pkgs/applications/networking/p2p/opentracker/default.nix
+++ b/pkgs/applications/networking/p2p/opentracker/default.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation {
     bittorrent-integration = nixosTests.bittorrent;
   };
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     homepage = "https://erdgeist.org/arts/software/opentracker/";
     license = licenses.beerware;
diff --git a/pkgs/applications/networking/p2p/opentracker/update.sh b/pkgs/applications/networking/p2p/opentracker/update.sh
new file mode 100755
index 000000000000..83f922e1aed0
--- /dev/null
+++ b/pkgs/applications/networking/p2p/opentracker/update.sh
@@ -0,0 +1,47 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts git jq nix nix-prefetch-git
+git_url='https://erdgeist.org/gitweb/opentracker'
+git_branch='master'
+git_dir='/var/tmp/opentracker.git'
+nix_file="$(dirname "${BASH_SOURCE[0]}")/default.nix"
+pkg='opentracker'
+
+set -euo pipefail
+
+info() {
+    if [ -t 2 ]; then
+        set -- '\033[32m%s\033[39m\n' "$@"
+    else
+        set -- '%s\n' "$@"
+    fi
+    printf "$@" >&2
+}
+
+old_rev=$(nix-instantiate --eval --strict --json -A "$pkg.src.rev" | jq -r)
+
+info "fetching $git_url..."
+if [ ! -d "$git_dir" ]; then
+    git init --initial-branch="$git_branch" "$git_dir"
+    git -C "$git_dir" remote add origin "$git_url"
+fi
+git -C "$git_dir" fetch origin "$git_branch"
+
+new_rev=$(git -C "$git_dir" log -n 1 --format='format:%H' "origin/$git_branch")
+info "latest commit: $new_rev"
+if [ "$new_rev" = "$old_rev" ]; then
+    info "$pkg is up-to-date."
+    exit
+fi
+
+new_version=$(
+    TZ=UTC0 git -C "$git_dir" \
+        log -n 1 \
+        --format='format:unstable-%cd' \
+        --date='format-local:%Y-%m-%d' \
+        "$new_rev"
+)
+new_sha256=$(nix-prefetch-git --rev "$new_rev" "$git_dir" | jq -r .sha256)
+update-source-version "$pkg" \
+    "$new_version" \
+    "$new_sha256" \
+    --rev="$new_rev"
