From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackages.later: False positive atomic detection
Date: Wed, 18 May 2022 14:13:10 +0000
Message-ID: <173497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173497
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rPackages.later` does not build on darwin aarch64. IIUC this is because the `configure` scripts has an atomic detection, which is false possitive.

### Steps To Reproduce
```
nix-build -A rPackages.later
```
### Build log
Build fails with
```
-latomic linker flag needed.
...
ld: library not found for -latomic
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
### Additional context
Applying this patch fixes the issues
```diff
--- a/configure	2022-05-18 15:11:29.290465967 +0200
+++ b/configure	2022-05-18 15:11:53.806777256 +0200
@@ -5,21 +5,6 @@
 # Find compiler
 CC=`"${R_HOME}"/bin/R CMD config CC`

-# Detect whether -latomic is needed during linking. This is needed on some
-# platforms, notably ARM (Raspberry Pi).
-echo "#include <stdint.h>
-uint64_t v;
-int main() {
-    return (int)__atomic_load_n(&v, __ATOMIC_ACQUIRE);
-}" | ${CC} -x c - -o /dev/null > /dev/null 2>&1
-
-if [ $? -eq 0 ]; then
-  echo "-latomic linker flag not needed."
-else
-  echo "-latomic linker flag needed."
-  EXTRA_PKG_LIBS=-latomic
-fi
-
 case "$CC" in
   *undefined*)
     echo "Found UBSAN. Will skip tests that raise false positives."
```
```
    R =
      let
        rPackages = pkgs.rPackages.override {
          overrides = {
            later = pkgs.rPackages.later.overrideAttrs (old: {
              # atomic detection is false positive on macOS aarch64
              patches = with pkgs; lib.optional (with stdenv; isAarch64 && isDarwin) ./r-later.patch;
            });
          };
        };
      in
      rWrapper.override {
        packages = with rPackages; [
          later
        ];
      };
```
I would provide a PR adding a patch to `pkgs/development/r-modules/patches` but since this patch is only required on darwin aarch64 I'm not sure how to proceed. Is this a nixpkgs bug or [r-lib/later](https://github.com/r-lib/later)?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173497
