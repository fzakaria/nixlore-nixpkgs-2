From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/38] setup.sh: shellcheck disable=SC1090
Date: Tue, 22 Jun 2021 01:32:58 +0000
Message-ID: <127736.patch.488a4f493486@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736/commits/488a4f493486b9b3b769b8e50bd0898af37c1ac9
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/koalaman/shellcheck/wiki/SC1090
---
 pkgs/stdenv/generic/setup.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 9975f97667e2..b2972bb0728b 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -64,6 +64,7 @@ _callImplicitHook() {
     if declare -F "$hookName" > /dev/null; then
         "$hookName"
     elif test -e "$hookName" ; then
+        # shellcheck disable=SC1090
         source "$hookName"
     elif [ -n "${!hookName:-}" ]; then
         eval "${!hookName}"
@@ -478,6 +479,7 @@ activatePackage() {
     (( "$hostOffset" <= "$targetOffset" )) || exit 1
 
     if [ -f "$pkg" ]; then
+        # shellcheck disable=SC1090
         source "$pkg"
     fi
 
@@ -1281,6 +1283,7 @@ showPhaseHeader() {
 
 genericBuild() {
     if [ -f "${buildCommandPath:-}" ]; then
+        # shellcheck disable=SC1090
         source "$buildCommandPath"
         return
     fi
