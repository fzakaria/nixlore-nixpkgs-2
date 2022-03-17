From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stdenv generic setup: add isAR function
Date: Thu, 17 Mar 2022 00:23:47 +0000
Message-ID: <164520.patch.3e07053f42e0@nixpkgs.nixlore.dev>
In-Reply-To: <164520@nixpkgs.nixlore.dev>
References: <164520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164520/commits/3e07053f42e01460c90d754bf4f0fd787f3527fa
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to allow us to identify AR archives (possibly static libraries)
---
 pkgs/stdenv/generic/setup.sh | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 350fff482528..6f31c9e97771 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -200,6 +200,17 @@ isELF() {
     if [ "$magic" = $'\177ELF' ]; then return 0; else return 1; fi
 }
 
+# Return success if the specified file is an AR archive
+isAR() {
+    local fn="$1"
+    local fd
+    local magic
+    exec {fd}< "$fn"
+    read -r -N 8 -u "$fd" magic
+    exec {fd}<&-
+    if [ "$magic" = $'!<arch>\n' ]; then return 0; else return 1; fi
+}
+
 # Return success if the specified file is a Mach-O object.
 isMachO() {
     local fn="$1"
