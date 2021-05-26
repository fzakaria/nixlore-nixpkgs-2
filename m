From: "Tobias Bergkvist" <tobias@bergkv.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/49] Use cc instead of gcc in makeBinaryWrapper
Date: Wed, 26 May 2021 23:50:41 +0000
Message-ID: <124556.patch.e3c94f3d6b23@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556/commits/e3c94f3d6b23a31b9a1b9dd6ba492b17cd23e57a
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/make-binary-wrapper.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
index f507f8c70cf8..2a05dfaf4e69 100644
--- a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
@@ -28,7 +28,7 @@ assertExecutable() {
 # use the `strings` command or open the binary file in a text editor.
 makeBinaryWrapper() {
     assertExecutable "$1"
-    makeDocumentedCWrapper "$1" "${@:3}" | gcc -Os -x c -o "$2" -
+    makeDocumentedCWrapper "$1" "${@:3}" | cc -Os -x c -o "$2" -
 }
 
 # Syntax: wrapProgramBinary <PROGRAM> <MAKE-WRAPPER FLAGS...>
