From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] setup.sh: shellcheck disable=SC1090
Date: Wed, 07 Jul 2021 06:49:24 +0000
Message-ID: <129506.patch.8dbbd8fbe35a@nixpkgs.nixlore.dev>
In-Reply-To: <129506@nixpkgs.nixlore.dev>
References: <129506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129506/commits/8dbbd8fbe35af1abdef13c9644d66fede07dc870
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/koalaman/shellcheck/wiki/SC1090
---
 pkgs/stdenv/generic/setup.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index ee44e7faa8df..42bfe4be5f18 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -70,6 +70,7 @@ _callImplicitHook() {
     if declare -F "$hookName" > /dev/null; then
         "$hookName"
     elif test -e "$hookName" ; then
+        # shellcheck disable=SC1090
         source "$hookName"
     elif [ -n "${!hookName:-}" ]; then
         eval "${!hookName}"
@@ -484,6 +485,7 @@ activatePackage() {
     (( "$hostOffset" <= "$targetOffset" )) || exit 1
 
     if [ -f "$pkg" ]; then
+        # shellcheck disable=SC1090
         source "$pkg"
     fi
 
@@ -1287,6 +1289,7 @@ showPhaseHeader() {
 
 genericBuild() {
     if [ -f "${buildCommandPath:-}" ]; then
+        # shellcheck disable=SC1090
         source "$buildCommandPath"
         return
     fi
