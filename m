From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/7]_flatpak:_1.14.0_=E2=86=92_1.14.1?=
Date: Mon, 10 Apr 2023 21:53:45 +0000
Message-ID: <225643.patch.1dcf6e168f2d@nixpkgs.nixlore.dev>
In-Reply-To: <225643@nixpkgs.nixlore.dev>
References: <225643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225643/commits/1dcf6e168f2d7db7db92a7f293e55b1515147295
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/flatpak/flatpak/releases/tag/1.14.1

SUMMARY: total=50; passed=38; skipped=0; failed=12; user=1229.5s; system=929.6s; maxrss=441956
FAIL: flatpak/test-bundle@system.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-bundle@user.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-prune.sh.test (Child process exited with code 1)
FAIL: flatpak/test-run@system,nodeltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-bundle@system-norevokefs.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@system-norevokefs,nodeltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@system-norevokefs,deltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@user,deltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@system,deltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-history.sh.test (Child process exited with code 1)
FAIL: flatpak/test-seccomp.sh.test (Child process exited with code 1)
FAIL: flatpak/test-run@user,nodeltas.wrap.test (Child process exited with code 1)
(cherry picked from commit d70098ec63b6339d877ad47594d9f518b495f616)
---
 pkgs/development/libraries/flatpak/default.nix        |  8 ++------
 .../libraries/flatpak/no-breaking-fish.patch          | 11 -----------
 2 files changed, 2 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/development/libraries/flatpak/no-breaking-fish.patch

diff --git a/pkgs/development/libraries/flatpak/default.nix b/pkgs/development/libraries/flatpak/default.nix
index 332dca5f8b18..a45e6767b954 100644
--- a/pkgs/development/libraries/flatpak/default.nix
+++ b/pkgs/development/libraries/flatpak/default.nix
@@ -54,14 +54,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flatpak";
-  version = "1.14.0";
+  version = "1.14.1";
 
   # TODO: split out lib once we figure out what to do with triggerdir
   outputs = [ "out" "dev" "man" "doc" "devdoc" "installedTests" ];
 
   src = fetchurl {
     url = "https://github.com/flatpak/flatpak/releases/download/${finalAttrs.version}/flatpak-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-jidpc3cOok3fJZetSuzTa5g5PmvekeSOF0OqymfyeBU="; # Taken from https://github.com/flatpak/flatpak/releases/
+    sha256 = "sha256-CjyCM0MBjMWJhrbIJUVgnIzb8Pul8B2IMHvRSstd058="; # Taken from https://github.com/flatpak/flatpak/releases/
   };
 
   patches = [
@@ -89,10 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/NixOS/nixpkgs/issues/53441
     ./unset-env-vars.patch
 
-    # Do not clear XDG_DATA_DIRS in fish shell
-    # https://github.com/flatpak/flatpak/pull/5123
-    ./no-breaking-fish.patch
-
     # The icon validator needs to access the gdk-pixbuf loaders in the Nix store
     # and cannot bind FHS paths since those are not available on NixOS.
     finalAttrs.passthru.icon-validator-patch
diff --git a/pkgs/development/libraries/flatpak/no-breaking-fish.patch b/pkgs/development/libraries/flatpak/no-breaking-fish.patch
deleted file mode 100644
index 2a67aead1201..000000000000
--- a/pkgs/development/libraries/flatpak/no-breaking-fish.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/profile/flatpak.fish
-+++ b/profile/flatpak.fish
-@@ -1,7 +1,7 @@
- if type -q flatpak
-     # Set XDG_DATA_DIRS to include Flatpak installations
- 
--    set -x --path XDG_DATA_DIRS
-+    set -x --path XDG_DATA_DIRS $XDG_DATA_DIRS
- 
-     set -q XDG_DATA_DIRS[1]; or set XDG_DATA_DIRS /usr/local/share /usr/share
-     set -q XDG_DATA_HOME; or set -l XDG_DATA_HOME $HOME/.local/share
