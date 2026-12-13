From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfan: fix non-functional checkPhase
Date: Sun, 13 Dec 2026 13:22:44 +0000
Message-ID: <601853.patch.1713b295f222@nixpkgs.nixlore.dev>
In-Reply-To: <601853@nixpkgs.nixlore.dev>
References: <601853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601853/commits/1713b295f2227927432bc6e871bfc774ab82a349
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bash exempts negated commands from `set -e`.

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I87417d8ed63d5bca314e446f4356ac1d6a6a6964
---
 pkgs/by-name/gf/gfan/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gf/gfan/package.nix b/pkgs/by-name/gf/gfan/package.nix
index eb5d726b4c6d..6be8ae786dad 100644
--- a/pkgs/by-name/gf/gfan/package.nix
+++ b/pkgs/by-name/gf/gfan/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./gfan-0.6.2-cddlib-prefix.patch
   ]
-  ++ lib.optionals (stdenv.cc.isClang) [
+  ++ lib.optionals stdenv.cc.isClang [
     ./gfan-0.8beta-libcxx-threading.patch
     (fetchpatch {
       name = "clang-fix-miscompilation.patch";
@@ -65,11 +65,14 @@ stdenv.mkDerivation (finalAttrs: {
   # stdout to see if anything failed.
   checkPhase = ''
     runHook preCheck
+
     make check | tee "$TMPDIR/test.log"
-    ! grep -q "Failed tests:" "$TMPDIR/test.log"
+    if grep -q "^Failed tests:" "$TMPDIR/test.log"; then
+      exit 1
+    fi
+
     runHook postCheck
   '';
-
   meta = {
     description = "Software package for computing Gröbner fans and tropical varieties";
     license =
