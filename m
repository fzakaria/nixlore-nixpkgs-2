From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: use command that doesn't exit with non zero
Date: Mon, 19 Jul 2021 02:46:41 +0000
Message-ID: <130592.patch.090b1623eb00@nixpkgs.nixlore.dev>
In-Reply-To: <130592@nixpkgs.nixlore.dev>
References: <130592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130592/commits/090b1623eb00a2cd1ca92abe8d6b73eb72678aff
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 066ef6ed9eb3..5a712d208bfa 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -68,9 +68,10 @@ _callImplicitHook() {
     local hookName="$2"
     if declare -F "$hookName" > /dev/null; then
         "$hookName"
-    elif type -p "$hookName" > /dev/null; then
+    elif [[ -e "$hookName" ]]; then
+        # shellcheck disable=SC1090
         source "$hookName"
-    elif [ -n "${!hookName:-}" ]; then
+    elif [[ -n "${!hookName:-}" ]]; then
         eval "${!hookName}"
     else
         return "$def"
