From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] stdenv: cross: insert no-op stages
Date: Fri, 25 Aug 2023 05:50:13 +0000
Message-ID: <251299.patch.232fdd8f3ae3@nixpkgs.nixlore.dev>
In-Reply-To: <251299@nixpkgs.nixlore.dev>
References: <251299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251299/commits/232fdd8f3ae3e97b4146ad84b507bfdc508c17a3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit inserts extra stages into the cross-compilation stdenv
bootstrap in order to prevent assumptions about the number of stages
from creeping back in (see previous commit).

If this commit is used without the previous commit, eval will fail
badly.  The no-op stages added by this commit serve as an example of
what wasn't possible before the PR which includes them.

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 pkgs/stdenv/cross/default.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index dac6d1241b363..9ff2c1b683e05 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -33,6 +33,27 @@ in lib.init bootStages ++ [
     allowCustomOverrides = true;
   })
 
+  # Prevent (some) unwanted assumptions about the number of stages
+  # from creeping in.  Previously, nixpkgs contained code which
+  # assumed that `pkgs.stdenv.__bootPackages == pkgs.stdenv.pkgsBuildHost`.
+  #
+  # We add this no-op stage here, between pkgsBuildHost and
+  # pkgsHostHost, in order to deliberately break any code which
+  # makes that assumption -- such code will likely fail since
+  # `pkgs.stdenv.__bootPackages.hostPlatform !=
+  # pkgs.stdenv.pkgsBuildHost.hostPlatform`, and will end up trying
+  # to run `hostPlatform` binaries during the build.
+  #
+  # We previously had two additional no-op stages: one before
+  # `pkgsBuildHost`, and one after `pkgsHostHost`.  However these
+  # appeared to increase eval-time CPU usage by 1%, which was deemed
+  # undesirable.  See https://github.com/NixOS/nixpkgs/pull/251299
+  #
+  (prevStage: {
+    inherit config overlays;
+    inherit (prevStage) stdenv;
+  })
+
   # Run Packages
   (buildPackages: let
     adaptStdenv =
