From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: separate command and conditional
Date: Fri, 23 Jul 2021 03:01:45 +0000
Message-ID: <131162.patch.2daead3098f9@nixpkgs.nixlore.dev>
In-Reply-To: <131162@nixpkgs.nixlore.dev>
References: <131162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131162/commits/2daead3098f996e330d5b2b3e3273b072029704c
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 066ef6ed9eb3..2410bc287b45 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -851,7 +851,10 @@ _defaultUnpack() {
 unpackFile() {
     curSrc="$1"
     header "unpacking source archive $curSrc" 3
-    if ! runOneHook unpackCmd "$curSrc"; then
+    local status
+    runOneHook unpackCmd "$curSrc"
+    status=$?
+    if (( status != 0)); then
         echo "do not know how to unpack source archive $curSrc"
         exit 1
     fi
