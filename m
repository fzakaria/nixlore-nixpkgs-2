From: "Bill Ewanick" <bill@ewanick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lemmy: change update script to be more idiomatic
Date: Tue, 23 Nov 2021 23:15:11 +0000
Message-ID: <147204.patch.0d44263cf698@nixpkgs.nixlore.dev>
In-Reply-To: <147204@nixpkgs.nixlore.dev>
References: <147204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147204/commits/0d44263cf698903552a09bb8e5be9a2b18243a38
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Raphael Megzari <raphael@megzari.com>
---
 pkgs/servers/web-apps/lemmy/update.sh | 31 ++++++++++++++-------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/servers/web-apps/lemmy/update.sh b/pkgs/servers/web-apps/lemmy/update.sh
index 846804a97e72..62159618ce2f 100755
--- a/pkgs/servers/web-apps/lemmy/update.sh
+++ b/pkgs/servers/web-apps/lemmy/update.sh
@@ -4,27 +4,27 @@
 # TODO set to `verbose` or `extdebug` once implemented in oil
 shopt --set xtrace
 
-var directory = $(dirname $0 | xargs realpath)
-var owner = "LemmyNet"
-var ui_repo = "lemmy-ui"
-var server_repo = "lemmy"
-var latest_rev = $(curl -q https://api.github.com/repos/${owner}/${server_repo}/releases/latest | \
+const directory = $(dirname $0 | xargs realpath)
+const owner = "LemmyNet"
+const ui_repo = "lemmy-ui"
+const server_repo = "lemmy"
+const latest_rev = $(curl -q https://api.github.com/repos/${owner}/${server_repo}/releases/latest | \
   jq -r '.tag_name')
-var latest_version = $(echo $latest_rev)
-var current_version = $(jq -r '.version' $directory/pin.json)
+const latest_version = $(echo $latest_rev)
+const current_version = $(jq -r '.version' $directory/pin.json)
 if ($latest_version === $current_version) {
   echo "lemmy is already up-to-date"
   return 0
 } else {
   # for some strange reason, hydra fails on reading upstream package.json directly
-  var source = "https://raw.githubusercontent.com/$owner/$ui_repo/$latest_version"
-  var package_json = "$(curl -qf $source/package.json)"
+  const source = "https://raw.githubusercontent.com/$owner/$ui_repo/$latest_version"
+  const package_json = $(curl -qf $source/package.json)
   echo $package_json > $directory/package.json
 
-  var server_tarball_meta = $(nix-prefetch-github $owner $server_repo --rev "$latest_rev")
-  var server_tarball_hash = "sha256-$(echo $server_tarball_meta | jq -r '.sha256')"
-  var ui_tarball_meta = $(nix-prefetch-github $owner $ui_repo --rev "$latest_rev")
-  var ui_tarball_hash = "sha256-$(echo $ui_tarball_meta | jq -r '.sha256')"
+  const server_tarball_meta = $(nix-prefetch-github $owner $server_repo --rev $latest_rev)
+  const server_tarball_hash = "sha256-$(echo $server_tarball_meta | jq -r '.sha256')"
+  const ui_tarball_meta = $(nix-prefetch-github $owner $ui_repo --rev $latest_rev)
+  const ui_tarball_hash = "sha256-$(echo $ui_tarball_meta | jq -r '.sha256')"
 
   jq ".version = \"$latest_version\" | \
       .\"serverSha256\" = \"$server_tarball_hash\" | \
@@ -32,12 +32,12 @@ if ($latest_version === $current_version) {
       .\"serverCargoSha256\" = \"\" | \
       .\"uiYarnDepsSha256\" = \"\"" $directory/pin.json | sponge $directory/pin.json
 
-  var new_cargo_sha256 = $(nix-build -A lemmy-server 2>&1 | \
+  const new_cargo_sha256 = $(nix-build -A lemmy-server 2>&1 | \
     tail -n 2 | \
     head -n 1 | \
     sd '\s+got:\s+' '')
 
-  var new_offline_cache_sha256 = $(nix-build -A lemmy-ui 2>&1 | \
+  const new_offline_cache_sha256 = $(nix-build -A lemmy-ui 2>&1 | \
     tail -n 2 | \
     head -n 1 | \
     sd '\s+got:\s+' '')
@@ -46,3 +46,4 @@ if ($latest_version === $current_version) {
       .\"uiYarnDepsSha256\" = \"$new_offline_cache_sha256\"" \
     $directory/pin.json | sponge $directory/pin.json
 }
+
