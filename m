From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] stdenv: fixLibtool: readArrayString NIX_LDFLAGS
Date: Wed, 07 Sep 2022 13:00:45 +0000
Message-ID: <190126.patch.ceaa1dff66cf@nixpkgs.nixlore.dev>
In-Reply-To: <190126@nixpkgs.nixlore.dev>
References: <190126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190126/commits/ceaa1dff66cf5efca1c2b10ebfeea00abfb6fbcf
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 32527610afc5..ba82f8b91581 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -997,9 +997,10 @@ patchPhase() {
 
 
 fixLibtool() {
-    local search_path
-    for flag in $NIX_LDFLAGS; do
-        case $flag in
+    local search_path flags flag
+    readarray -d '' flags < <(<<<"$NIX_LDFLAGS" xargs -r printf '%s\0')
+    for flag in "${flags[@]}"; do
+        case "$flag" in
             -L*)
                 search_path+=" ${flag#-L}"
                 ;;
