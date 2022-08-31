From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixup! wip it's all fscked
Date: Wed, 31 Aug 2022 00:24:51 +0000
Message-ID: <189042.patch.e7ab54a2449a@nixpkgs.nixlore.dev>
In-Reply-To: <189042@nixpkgs.nixlore.dev>
References: <189042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189042/commits/e7ab54a2449a8c3ae8261ef4a37b5cf78ad989ea
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/conan/hooks/default.nix    | 13 -------------
 .../octave-write-required-octave-packages-hook.sh   |  6 ------
 2 files changed, 19 deletions(-)
 delete mode 100644 pkgs/development/tools/build-managers/conan/hooks/default.nix
 delete mode 100644 pkgs/development/tools/build-managers/conan/hooks/octave-write-required-octave-packages-hook.sh

diff --git a/pkgs/development/tools/build-managers/conan/hooks/default.nix b/pkgs/development/tools/build-managers/conan/hooks/default.nix
deleted file mode 100644
index f47560921af3..000000000000
--- a/pkgs/development/tools/build-managers/conan/hooks/default.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-# Hooks for building Octave packages.
-{ octave
-, lib
-, callPackage
-, makeSetupHook
-}:
-
-rec {
-  writeRequiredOctavePackagesHook = callPackage ({ }:
-    makeSetupHook {
-      name = "write-required-octave-packages-hook";
-    } ./write-required-octave-packages-hook.sh) {};
-}
diff --git a/pkgs/development/tools/build-managers/conan/hooks/octave-write-required-octave-packages-hook.sh b/pkgs/development/tools/build-managers/conan/hooks/octave-write-required-octave-packages-hook.sh
deleted file mode 100644
index c5f41005dbe7..000000000000
--- a/pkgs/development/tools/build-managers/conan/hooks/octave-write-required-octave-packages-hook.sh
+++ /dev/null
@@ -1,6 +0,0 @@
-#TODO: Make a hook which does equivalent to https://docs.conan.io/en/latest/reference/conanfile/tools/cmake/cmakedeps.html
-# https://github.com/conan-io/conan/blob/develop/conan/tools/cmake/cmakedeps/templates/config.py
-# so can use as a dep in conan projects
-
-
-https://blog.karatos.in/a?ID=01000-1cfb4754-689d-453a-8ac6-3b711d59186b - use cmake right
